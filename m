From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regina-normal: init at 7.4.1
Date: Thu, 10 Jul 2025 04:55:54 +0000
Message-ID: <423945.rc2196564766@nixpkgs.nixlore.dev>
In-Reply-To: <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
References: <423945@nixpkgs.nixlore.dev> <423945.patch.41d01e430f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423945#discussion_r2196564766
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/regina-normal/package.nix b/pkgs/by-name/re/regina-normal/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    patchShebangs utils/testsuite/*.{in,test,sh} python/testsuite/test*.in python/regina-python.in
> +  '';
> +
> +  env = {
> +    PKG_CONFIG_PATH = "${graphviz}/lib/pkgconfig";
> +    PERL_PYLIBDIR = "${placeholder "out"}/${python3.sitePackages}";
> +    NIX_CFLAGS_COMPILE = "-I${graphviz}/include/graphviz";
> +    NIX_LDFLAGS = "-L${graphviz}/lib -lgvc";

Again, stdenv is already aware of graphviz
