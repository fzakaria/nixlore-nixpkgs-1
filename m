From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 16.0.0 -> 16.0.1
Date: Fri, 11 Oct 2024 08:28:31 +0000
Message-ID: <347852.rc1796615140@nixpkgs.nixlore.dev>
In-Reply-To: <347852.rc1796592021@nixpkgs.nixlore.dev>
References: <347852@nixpkgs.nixlore.dev> <347852.rc1796592021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347852#discussion_r1796615140
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -46,6 +47,8 @@ rustPlatform.buildRustPackage rec {
>      installManPage topgrade.8
>    '';
>  
> +  passthru.updateScript = nix-update-script { };

With this, we can use `nix-shell maintainers/scripts/update.nix` to perform an update.
