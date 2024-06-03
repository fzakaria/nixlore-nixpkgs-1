From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-clocks: 'playbin' element not found
Date: Mon, 03 Jun 2024 06:55:42 +0000
Message-ID: <316781.c2144414338@nixpkgs.nixlore.dev>
In-Reply-To: <316781@nixpkgs.nixlore.dev>
References: <316781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316781#issuecomment-2144414338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Sounds like we forgot to add GStreamer to buildInputs in the previous bump (https://gitlab.gnome.org/GNOME/gnome-clocks/-/merge_requests/253 in GNOME 45). It works on GNOME Shell because it leaks GStreamer into environment, masking this issue.

The sound theme can be removed.

On Mon, 3 Jun 2024, 04:27 hakan-demirli, ***@***.***> wrote:

> Describe the bug
>
> Gnome clocks fails to play alarm. Emits following error:
> (org.gnome.clocks:7621): GStreamer-Play-ERROR **: 05:20:00.109: GstPlay:
> 'playbin' element not found, please check your setup Trace/breakpoint trap
> (core dumped)
> Steps To Reproduce
>
> Steps to reproduce the behavior:
>
>    1. nix shell nixpkgs#gnome.gnome-clocks
>    2. gnome-clocks
>    3. set an alarm for 1 min later and wait.
>    4. observe the crash
>
> Additional context
>
> I use Hyprland not gnome. If it is expected for clocks to not work in
> other desktop environments, I am sorry for the noise.
> Notify maintainers
>
> @jtojnar <https://github.com/jtojnar>
> Metadata
>
> Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.
>
> ***@***.***:~]$ nix-shell -p nix-info --run "nix-info -m"
>  - system: `"x86_64-linux"` - host os: `Linux 6.9.2, NixOS, 24.11 (Vicuña), 24.11.20240527.9ca3f64` - multi-user?: `yes` - sandbox: `yes` - version: `nix-env (Nix) 2.18.2` - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source`
>
> ------------------------------
>
> Add a 👍 reaction
> <https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/>
> to issues you find important
> <https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc>
> .
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/316781>, or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFMEY6NAUUYRFFFT6FEYK3ZFPICNAVCNFSM6AAAAABIVTMUQCVHI2DSMVQWIX3LMV43ASLTON2WKOZSGMZTAMBTGU4TQOI>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
