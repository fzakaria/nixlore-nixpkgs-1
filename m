From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Thu, 19 Oct 2023 08:54:16 +0000
Message-ID: <261798.rc1365155445@nixpkgs.nixlore.dev>
In-Reply-To: <261798.rc1364307789@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev> <261798.rc1364307789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#discussion_r1365155445
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -371,7 +373,7 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
>    '';
>  
> -  outputs = [ "out" "man" "dev" ];
> +  outputs = [ "out" "dev" ] ++ (lib.optional (!onlyLibs) "man");

The man pages output ends up being empty and the build logic doesn't like that. The systemd build system also has no tag to install the man pages, as far as I can see.
