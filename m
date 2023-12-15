From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mpvScripts.{blacklistExtensions,_seekTo}:_unsta?= =?utf-8?q?ble-2022-10-02_=E2=86=92_2023-11-25?=
Date: Fri, 15 Dec 2023 15:43:44 +0000
Message-ID: <272108.rc1428122549@nixpkgs.nixlore.dev>
In-Reply-To: <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
References: <272108@nixpkgs.nixlore.dev> <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272108#discussion_r1428122549
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
> @@ -10,24 +11,30 @@ let
> [...]
>          homepage = "https://github.com/occivink/mpv-scripts";
>          license = licenses.unlicense;
>          maintainers = with maintainers; [ nicoo ];
> +
> +        # Sad hack needed to make `common-updaters` work here
> +        position = with builtins;
> +          let pos = unsafeGetAttrPos "version" self;
> +          in "${pos.file}:${toString pos.line}";

It is possible to set `pos` passed to `mkDerivation` instead?

https://github.com/NixOS/nixpkgs/blob/bd464981e07c97f47585366a47f7cd35e7f7726c/pkgs/stdenv/generic/make-derivation.nix#L174-L179
