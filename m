From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: fix build against mupdf >= 1.25.0
Date: Sat, 12 Apr 2025 08:13:10 +0000
Message-ID: <397905.rc2040605261@nixpkgs.nixlore.dev>
In-Reply-To: <397905.patch.b4c2e8ef4f31@nixpkgs.nixlore.dev>
References: <397905@nixpkgs.nixlore.dev> <397905.patch.b4c2e8ef4f31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397905#discussion_r2040605261
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k2/k2pdfopt/package.nix b/pkgs/by-name/k2/k2pdfopt/package.nix
> @@ -117,13 +118,39 @@ stdenv.mkDerivation rec {
> [...]
>          '';
>        };
> +      # TODO: remove workaround with conflicting hunk when mupdf in k2pdfopt is updated to 1.25.0 or later
> +      mupdf_conflict =
> +        hash: revert:
> +        fetchpatch {
> +          name = "mupdf-conflicting-hunk" + (lib.optionalString revert "-reverted") + ".patch";
> +          url = "https://github.com/ArtifexSoftware/mupdf/commit/bd8d337939f36f55b96cb6984f5c7bbf2f488ce0.patch";

Maybe explain a bit what exactly this patch does for us, why it's needed.
