From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:59:00 +0000
Message-ID: <346043.rc1786278630@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.6986cab64be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786278630
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18810,14 +18810,22 @@ with pkgs;
> [...]
> +  xcbuild = callPackage ../by-name/xc/xcbuild/wrapper.nix {
>      inherit (darwin.apple_sdk.frameworks) CoreServices CoreGraphics ImageIO;
> +    stdenv =
> +      # xcbuild is included in the SDK. Avoid an infinite recursion by using a bootstrap stdenv.
> +      if stdenv.hostPlatform.isDarwin then
> +        darwin.bootstrapStdenv
> +      else
> +        stdenv;

Same question as for `atf`. (Feel free to answer these all in one go, of course.)
