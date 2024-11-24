From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 24 Nov 2024 14:41:05 +0000
Message-ID: <333545.rc1855465844@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1855449674@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1855449674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855465844
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,109 @@
> [...]
> +  lib,
> +  nodejs,
> +  python311,
> +  util-linux,
> +  ffmpeg,
> +
> +  # Current derivation only suports linux-x86_64 (contributions welcome, without libTensorflow builtin webassembly can be used)
> +  useLibTensorflow ? stdenv.isx86_64 && stdenv.isLinux,

If you set it to false only the wasm version will work, (as the patch phase disables the installation). TensorFlow only supports  64 bit machines anyway (it does also support darwin, but I have no such device to test with). 

It should work on all platforms, just slower in WASM mode :sweat_smile:
