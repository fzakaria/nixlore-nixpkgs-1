From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Fri, 14 Mar 2025 22:27:56 +0000
Message-ID: <386789.rc1996372253@nixpkgs.nixlore.dev>
In-Reply-To: <386789.patch.16aef35e9d34@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.patch.16aef35e9d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r1996372253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/package.nix b/pkgs/by-name/pu/pulumi/package.nix
> @@ -118,18 +117,7 @@ buildGoModule rec {
> [...]
> -        {
> -          nativeBuildInputs = [ makeWrapper ];
> -        }
> -        ''
> -          mkdir -p $out/bin
> -          makeWrapper ${pulumi}/bin/pulumi $out/bin/pulumi \
> -            --suffix PATH : ${lib.makeBinPath (f pulumiPackages)} \
> -            --set LD_LIBRARY_PATH "${lib.getLib stdenv.cc.cc}/lib"

The LD_LIBRARY_PATH seems to be removed while splitting this into a separate file in the first commit. It's unclear whether that's on purpose, because nothing in the commit message hints at it.
