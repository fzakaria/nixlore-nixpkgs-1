From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Tue, 25 Mar 2025 15:37:15 +0000
Message-ID: <386789.rc2012392052@nixpkgs.nixlore.dev>
In-Reply-To: <386789.rc1996372253@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.rc1996372253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r2012392052
X-GitHub-Login: tie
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

Updated commit message. Pulumi and its plugins are self-contained executables, so it does not make sense to set `LD_LIBRARY_PATH`, even for plugins acquired from the Pulumi package registry.
