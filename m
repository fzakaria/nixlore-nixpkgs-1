From: "ningw42" <ningw42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 12:58:54 +0000
Message-ID: <280826.c1892132329@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1892132329
X-GitHub-Login: ningw42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here. It was working approx. last Dec. I don't have a specific commit hash. Adding `pcscliteWithPolkit.out` to `systemPackages` works for me.

```bash
Jan 15 20:41:28 yuki systemd[1]: Started PC/SC Smart Card Daemon.
Jan 15 20:41:38 yuki pcscd[485297]: 00000000 auth.c:125:IsClientAuthorized() Error in authorization: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.debian.pcsc-lite.access_pcsc is not registered
Jan 15 20:41:38 yuki pcscd[485297]: 00000016 auth.c:143:IsClientAuthorized() Process 480685 (user: 1000) is NOT authorized for action: access_pcsc
Jan 15 20:41:38 yuki pcscd[485297]: 00000052 winscard_svc.c:355:ContextThread() Rejected unauthorized PC/SC client
Jan 15 20:42:39 yuki systemd[1]: pcscd.service: Deactivated successfully.
```

```bash
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.11, NixOS, 24.05 (Uakari), 24.05.20240113.9b19f5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels($user): `"home-manager"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
