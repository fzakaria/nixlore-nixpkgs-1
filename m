From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 19:14:42 +0000
Message-ID: <387029.rc1980085226@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1980085226
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
> @@ -1,45 +1,55 @@
> [...]
>    hdparm,
>    smartmontools,
>    nixosTests,
> +  makeWrapper,
>  }:
> -
> -python3Packages.buildPythonPackage rec {
> +rustPlatform.buildRustPackage rec {

Please use the finalAttrs pattern, Rust builders support it now.
