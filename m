From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init compressDrv and compressDrvWeb
Date: Sat, 20 Jul 2024 16:59:19 +0000
Message-ID: <292324.rc1685503076@nixpkgs.nixlore.dev>
In-Reply-To: <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
References: <292324@nixpkgs.nixlore.dev> <292324.patch.bbd0655ae828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292324#discussion_r1685503076
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +} @ args: let
> +  validProg = ext: prog: let
> +    matches = (builtins.length (builtins.split "\\{}" prog) - 1) / 2;
> +  in
> +    lib.assertMsg
> +    (matches == 1)
> +    "compressor-${ext} needs to have exactly one '{}', found ${builtins.toString matches}";
> +  compressorMap = lib.filterAttrs (k: _: (lib.hasPrefix "compressor-" k)) args;

This seems a little odd to me. Why not use an attribute-set directly? I.e. `compressors = { gc = "value of compressor-gz"; }`?
