From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 16:59:15 +0000
Message-ID: <317258.rc1638562714@nixpkgs.nixlore.dev>
In-Reply-To: <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev> <317258.patch.e329e660bb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#discussion_r1638562714
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  # ./update-deps.sh angle2 dng_sdk piex sfntly
> +  depSrcs = import ./deps.nix { inherit fetchgit; };
> +in
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "skia-aseprite";
> +  version = "m102-861e4743af";
> +
> +  passthru.updateScript = gitUpdater { };

Please move `passthru` to just before `meta`.
