From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Fri, 12 Jan 2024 15:56:15 +0000
Message-ID: <280525.rc1450637587@nixpkgs.nixlore.dev>
In-Reply-To: <280525.rc1450630706@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev> <280525.rc1450630706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#discussion_r1450637587
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/polylux2pdfpc/default.nix b/pkgs/tools/typesetting/polylux2pdfpc/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, rustPlatform, fetchFromGitHub, nix-update-script }:
> +
> +let
> +  dirname = "pdfpc-extractor";
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "polylux2pdfpc";
> +  version = "0.3.1";

I wasn't sure what to put as the version, since the author doesn't seem to be properly releasing tags for this "sub package". I'm afraid that the code might change in the future without the version changing.

I settled on 0.3.1 because that's what the AUR package is using: https://aur.archlinux.org/packages/polylux2pdfpc (and this tool was only introduced in version 0.3.0 of the parent package: https://polylux.dev/book/changelog.html)

If you think 0.1.0 is preferable (or `unstable-2023-08-25`, the date of the last commit on that folder), I have no objections to changing it to that.

Thoughts?
