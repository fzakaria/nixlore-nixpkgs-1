From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: add platforms.linux to meta
Date: Tue, 14 May 2024 10:46:32 +0000
Message-ID: <311603.rc1599802483@nixpkgs.nixlore.dev>
In-Reply-To: <311603.rc1599780137@nixpkgs.nixlore.dev>
References: <311603@nixpkgs.nixlore.dev> <311603.rc1599780137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311603#discussion_r1599802483
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -55,12 +55,13 @@ resholve.mkDerivation rec {
> [...]
>    };
>  
> -  meta = with lib; {
> +  meta = {
>      description = "A NordVPN Wireguard (NordLynx) client in POSIX shell";
>      homepage = "https://github.com/phirecc/wgnord";
>      changelog = "https://github.com/phirecc/wgnord/releases/tag/v${version}";
> -    maintainers = with lib.maintainers; [ urandom ];

Depends, but having a `with lib;` scope and then `with maintains;` is a nested `with` scope.

For my shake writing `with lib.maintainers` would also be fine.
