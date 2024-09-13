From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-loader: make it work on 32-bit applications on 64-bit inode filesystems
Date: Fri, 13 Sep 2024 17:18:54 +0000
Message-ID: <341557.rc1759227240@nixpkgs.nixlore.dev>
In-Reply-To: <341557.patch.a797b80b6dec@nixpkgs.nixlore.dev>
References: <341557@nixpkgs.nixlore.dev> <341557.patch.a797b80b6dec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341557#discussion_r1759227240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
> @@ -50,4 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
>      broken = finalAttrs.version != vulkan-headers.version;
>      pkgConfigModules = [ "vulkan" ];
>    };
> +} // lib.optionalAttrs stdenv.isi686 {
> +  NIX_CFLAGS_COMPILE = "-D_FILE_OFFSET_BITS=64";

Please inline this. Things behind meta are very often overlooked
