From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: split outputs, better platform support, and general cleanup.
Date: Fri, 08 Nov 2024 02:09:24 +0000
Message-ID: <293962.rc1833605624@nixpkgs.nixlore.dev>
In-Reply-To: <293962.r2422543744@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev> <293962.r2422543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962#discussion_r1833605624
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -139,10 +151,16 @@ stdenv.mkDerivation (self: {
>        url = "https://github.com/avast/retdec/commit/dbaab2c3d17b1eae22c581e8ab6bfefadf4ef6ae.patch";
>        hash = "sha256-YqHYPGAGWT4x6C+CpsOSsOIZ+NPM2FBQtGQFs74OUIQ=";
>      })
> +    # aarch64 compatibility: https://github.com/avast/retdec/pull/1195
> +    (fetchpatch {
> +      url = "https://github.com/avast/retdec/commit/93233e79a0b14e6aeeee6b117a1c93feba88577b.patch";
> +      hash = "sha256-0VT7J9mcrneUo80BSi+unqCGdNNp4HaRx615M6hm0n8=";
> +    })

Since this is unmerged, we’d prefer to have a vendored patch in‐tree to avoid GitHub GC issues.
