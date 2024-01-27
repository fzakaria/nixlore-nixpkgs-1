From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cling, xeus-cling: vendor llvm
Date: Sat, 27 Jan 2024 03:40:54 +0000
Message-ID: <283989.rc1468298014@nixpkgs.nixlore.dev>
In-Reply-To: <283989.patch.af5769db7e58@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev> <283989.patch.af5769db7e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989#discussion_r1468298014
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -34,36 +34,37 @@
> [...]
> -  fixedLlvmDev = runCommand "llvm-dev-${llvmPackages_9.llvm.version}" { buildInputs = [git]; } ''
> -    mkdir $out
> -    cp -r ${llvmPackages_9.llvm.dev}/include $out
> -    cd $out
> -    chmod -R u+w include
> -    git apply ${./fix-llvm-include.patch}
> -  '';
> +  version = "0.9";

This should probably be `1.0` to pick up the latest support. We may need to ping the Cling team to get them to cut a Git release with a tag.
