From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyuv: Apply patch to fix ARGBToRGB565DitherRow_C on big-endian
Date: Tue, 22 Jul 2025 18:28:09 +0000
Message-ID: <425499.rc2223470504@nixpkgs.nixlore.dev>
In-Reply-To: <425499.patch.369d01f47aa6@nixpkgs.nixlore.dev>
References: <425499@nixpkgs.nixlore.dev> <425499.patch.369d01f47aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425499#discussion_r2223470504
X-GitHub-Login: Leixb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
> @@ -17,6 +17,11 @@ stdenv.mkDerivation {
>      hash = "sha256-4Irs+hlAvr6v5UKXmKHhg4IK3cTWdsFWxt1QTS0rizU=";
>    };
>  
> +  patches = [

We can add the patch only when `stdenv.targetPlatform.isBigEndian`, no need to mass rebuild.
