From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: install npth-config binary
Date: Tue, 23 Apr 2024 07:35:56 +0000
Message-ID: <302574.rc1575788200@nixpkgs.nixlore.dev>
In-Reply-To: <302574.patch.d0111a46c5c6@nixpkgs.nixlore.dev>
References: <302574@nixpkgs.nixlore.dev> <302574.patch.d0111a46c5c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302574#discussion_r1575788200
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/npth/default.nix b/pkgs/development/libraries/npth/default.nix
> @@ -18,13 +18,19 @@ stdenv.mkDerivation rec {
> [...]
>    passthru.tests = {
>      musl = pkgsCross.musl64.npth;
>    };
>  
> +  postInstall = ''
> +    rm -rf $out/bin
> +    install -Dm755 npth-config -t $dev/bin
> +  '';

@alyssais would that work?
