From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttfb: 1.7.0 -> 1.10.0
Date: Tue, 14 Nov 2023 20:08:17 +0000
Message-ID: <267520.rc1393207895@nixpkgs.nixlore.dev>
In-Reply-To: <267520.patch.dcf427140d8a@nixpkgs.nixlore.dev>
References: <267520@nixpkgs.nixlore.dev> <267520.patch.dcf427140d8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267520#discussion_r1393207895
X-GitHub-Login: phip1611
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

@SuperSandro2000 I'm not sure if I need this now, as the binary also don't depend on openssl anymore (it uses rustls now). Advice?
