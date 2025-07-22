From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyuv: Apply patch to fix ARGBToRGB565DitherRow_C on big-endian
Date: Tue, 22 Jul 2025 20:36:38 +0000
Message-ID: <425499.rc2223775701@nixpkgs.nixlore.dev>
In-Reply-To: <425499.rc2223470504@nixpkgs.nixlore.dev>
References: <425499@nixpkgs.nixlore.dev> <425499.rc2223470504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425499#discussion_r2223775701
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation {
>      hash = "sha256-4Irs+hlAvr6v5UKXmKHhg4IK3cTWdsFWxt1QTS0rizU=";
>    };
>  
> +  patches = [

I'd prefer to take the mass-rebuild and have it go through staging, to avoid bitrot from nobody applying this most of the time.
