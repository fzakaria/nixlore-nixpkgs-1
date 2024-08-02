From: "cnemo-cenic" <cnemo-cenic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: 3.99.0 -> 3.122.0
Date: Fri, 02 Aug 2024 01:14:56 +0000
Message-ID: <325527.rc1701063620@nixpkgs.nixlore.dev>
In-Reply-To: <325527.patch.fa262929a3e3@nixpkgs.nixlore.dev>
References: <325527@nixpkgs.nixlore.dev> <325527.patch.fa262929a3e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325527#discussion_r1701063620
X-GitHub-Login: cnemo-cenic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -131,7 +131,7 @@ buildGoModule rec {
>        ''
>          mkdir -p $out/bin
>          makeWrapper ${pulumi}/bin/pulumi $out/bin/pulumi \
> -          --suffix PATH : ${lib.makeSearchPath "bin" (f pulumiPackages)}
> +          --set LD_LIBRARY_PATH "${stdenv.cc.cc.lib}/lib

You're missing a quote at the end of this line.
