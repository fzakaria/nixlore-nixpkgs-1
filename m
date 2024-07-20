From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 20 Jul 2024 16:52:45 +0000
Message-ID: <292324.rc1685500014@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1685500014
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -0,0 +1,111 @@
> [...]
> +  compressDrv,
> +}: drv: {
> +  formats ? ["css" "js" "svg" "ttf" "eot" "txt" "xml" "map" "html" "json" "webmanifest"],
> +  extraFormats ? [],
> +  compressors ? ["gz" "br"],
> +  extraCompressors ? [],
> +  ...
> +} @ args:

If I understand it correctly, we silently ignore all arguments that don't start with `compressor-`, correct?
Wouldn't it make sense to explicitly error out then? Silently ignoring stuff is pretty painful to debug usually.
