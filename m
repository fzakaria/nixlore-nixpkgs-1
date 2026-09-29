From: "rlue" <rlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Tue, 29 Sep 2026 01:47:51 +0000
Message-ID: <290926.c5882082202@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-5882082202
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!WARNING]
> AI slop ahead

I ran into this issue myself; @kolypto's fix did in fact resolve it for me. In case it is of any use to the maintainers, here is Claude's analysis of the issue.

> The `allow_active` default cannot be satisfied on NixOS, which is why this keeps
> resurfacing and why every workaround in this thread ends up granting the action
> unconditionally.
>
> `org.debian.pcsc-lite.access_pcsc` is `allow_any=no / allow_inactive=no /
> allow_active=yes`, and polkit derives "active" from the *client process's* login
> session. With `programs.gnupg.agent.enable = true`, gpg-agent is a systemd **user**
> unit, so scdaemon is parented to the user manager and has no login session at all:
>
>     $ cat /proc/$(pgrep -x scdaemon)/cgroup
>     0::/user.slice/user-1000.slice/user@1000.service/app.slice/gpg-agent.service
>
>     $ pkcheck --action-id org.debian.pcsc-lite.access_pcsc --process $(pgrep -x scdaemon)
>     Not authorized.
>
> So this is neither a missing-policy-file problem (that was #280826 / #281421) nor
> seat- or SSH-dependent — it fails identically for a user logged in on seat0. On
> Debian, gpg-agent is forked from a session process and inherits its session, which
> is why upstream's `allow_active=yes` default works there and not here.
>
> A scoped workaround — the ones posted above omit the subject check and hand PC/SC
> to every user on the machine, including remote and inactive ones:
>
>     security.polkit.extraConfig = ''
>       polkit.addRule(function(action, subject) {
>         if ((action.id == "org.debian.pcsc-lite.access_pcsc" ||
>              action.id == "org.debian.pcsc-lite.access_card") &&
>             subject.user == "alice") {
>           return polkit.Result.YES;
>         }
>       });
>     '';
>
> Worth noting that fixing this only exposes a second, independent failure: with
> pcscd enabled, `92_pcscd_ccid.rules` assigns the USB node to group `pcscd`, so
> scdaemon's built-in CCID driver gets EACCES, reports it as `No such device`, and
> does *not* fall back to PC/SC. #184493 (open since 2022) is the module-side fix for
> that half. Both are needed before `services.pcscd` + `programs.gnupg.agent` works
> out of the box.
>
> Reproduced on nixpkgs b1b8759, pcsclite-with-polkit 2.4.1, gnupg 2.4.9,
> YubiKey 5 (1050:0406).
