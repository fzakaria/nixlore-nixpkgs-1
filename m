From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: display proper error message when encountering not trusted certificate
Date: Sat, 25 Jan 2025 18:57:48 +0000
Message-ID: <351920.rc1929593738@nixpkgs.nixlore.dev>
In-Reply-To: <351920.patch.ffbd9a705c43@nixpkgs.nixlore.dev>
References: <351920@nixpkgs.nixlore.dev> <351920.patch.ffbd9a705c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351920#discussion_r1929593738
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
> @@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "--without-ca-path"
>      ] ++ lib.optionals (!gnutlsSupport && !opensslSupport && !wolfsslSupport && !rustlsSupport) [
>        "--without-ssl"
> -    ] ++ lib.optionals (rustlsSupport && !stdenv.hostPlatform.isDarwin) [
> +    ] ++ lib.optionals ((opensslSupport || rustlsSupport) && !stdenv.hostPlatform.isDarwin) [

may still not fix the problem on Darwin; unsure the lineage of this code
