From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: general option improvements
Date: Sat, 20 Jan 2024 16:45:34 +0000
Message-ID: <281605.rc1460541425@nixpkgs.nixlore.dev>
In-Reply-To: <281605.rc1460476686@nixpkgs.nixlore.dev>
References: <281605@nixpkgs.nixlore.dev> <281605.rc1460476686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281605#discussion_r1460541425
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -703,8 +708,10 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>      license = with licenses; [ lgpl21Plus ]

The free licenses also all still apply to at least some parts of the code. Distributors must accompany the artifacts with the license text and copyright notices with most FOSS licenses. IANAL but I think we're fulfilling our legal obligations here.

The real "license" of a package is also always the composite of all of these licenses. If you don't accept one of them, you don't even have the right to download and run the package.  

This nature of licenses is also important in cases such as i.e. `[ unfreeRedistributable gpl3Plus ]` where you *cannot* actually redistribute the resulting package as the GPLv3 only allows redistribution according to its terms for the entire code-base which are not compatible with the terms of unfreeRedistributable.

We need a proper system for these composite license due to problems like this. I'll open an issue on that.
