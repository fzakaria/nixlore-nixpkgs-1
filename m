From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortune: fix cross build
Date: Sun, 26 Jan 2025 15:26:38 +0000
Message-ID: <376323.rc1929800072@nixpkgs.nixlore.dev>
In-Reply-To: <376323.patch.ab746f1cd727@nixpkgs.nixlore.dev>
References: <376323@nixpkgs.nixlore.dev> <376323.patch.ab746f1cd727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376323#discussion_r1929800072
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fortune/package.nix b/pkgs/by-name/fo/fortune/package.nix
> @@ -20,11 +21,16 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      cmake
> +      perl
> +      rinutils
> +    ]
> +    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +      # "strfile" must be in PATH for cross-compiling builds.
> +      fortune

I'm not  be familiar with cross building. 
Could you tell me why it is necessary to depend on itself? 
And cannot we use `finalAttrs` with `stdenv.mkDerivation` here?
