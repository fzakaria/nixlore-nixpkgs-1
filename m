From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Sun, 24 Nov 2024 13:23:08 +0000
Message-ID: <333545.rc1855449674@nixpkgs.nixlore.dev>
In-Reply-To: <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.patch.7c9903f45348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1855449674
X-GitHub-Login: Ma27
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

What is the alternative to this? Will it be downloaded at runtime? Or just fail?
Perhaps it's also fine to just support x86_64-linux for now with meta.platforms.
