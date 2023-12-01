From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfb: 1.7.0 -> 1.10.0
Date: Fri, 01 Dec 2023 00:59:51 +0000
Message-ID: <267520.rc1411478626@nixpkgs.nixlore.dev>
In-Reply-To: <267520.rc1393207895@nixpkgs.nixlore.dev>
References: <267520@nixpkgs.nixlore.dev> <267520.rc1393207895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267520#discussion_r1411478626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ttfb/default.nix b/pkgs/development/tools/ttfb/default.nix
> @@ -1,40 +1,34 @@
> [...]
>    buildFeatures = [ "bin" ];
>  
> -  nativeBuildInputs = [ pkg-config ];
> -
> -  buildInputs = [
> -    openssl
> -  ] ++ lib.optionals stdenv.isDarwin [
> +  buildInputs = lib.optionals stdenv.isDarwin [

Remove it and see how that works. Ofborg should build it for darwin
