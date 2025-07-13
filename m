From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request package Collections-C
Date: Sun, 13 Jul 2025 19:47:22 +0000
Message-ID: <424833.c3067266520@nixpkgs.nixlore.dev>
In-Reply-To: <424833@nixpkgs.nixlore.dev>
References: <424833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424833#issuecomment-3067266520
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see you've got a good derivation already, so instead of uploading mine I'll just offer some fixes for yours.

1) Add `pkg-config` to the `nativeBuildInputs` so that during the build a `lib/pkgconfig` directory is created with a `*.pc` file.
2) You'll need to add `cmakeFlags = [ "-DSHARED=True" ];` to your derivation, as by default this project seems to prefer creating static objects

If this is your first PR and/or you aren't sure how to format the derivation to create a PR, I advise that you take a run through [CONTRIBUTING.MD](https://github.com/NixOS/nixpkgs/blob/9897dbd7f7751d50e26597fd8d16402f39d07477/CONTRIBUTING.md) and peek at some derivations to see how we write derivations in Nixpkgs (I like looking at [GNU Hello](https://github.com/NixOS/nixpkgs/blob/9897dbd7f7751d50e26597fd8d16402f39d07477/pkgs/by-name/he/hello/package.nix) to remind myself what I should do).

Feel free to ping me when you make your PR and I'll happily guide you further
