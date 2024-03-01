From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 15:27:41 +0000
Message-ID: <290706.rc1509158721@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508890648@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508890648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509158721
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +     cd $out
> +     cp ${ceConfigFile} etc/config/compiler-explorer.defaults.properties
> +     cp ${executionConfigFile} etc/config/execution.defaults.properties
> +     cp ${cConfigFile} etc/config/c.defaults.properties
> +     cp ${cppConfigFile} etc/config/c++.defaults.properties
> +     cp ${rustConfigFile} etc/config/rust.defaults.properties
> +     cp ${pythonConfigFile} etc/config/python.defaults.properties
> +     cp ${goConfigFile} etc/config/go.defaults.properties

> Fair point. Maybe we can bundle a configuration for non Nixos which uses compilers on PATH or from /use/bin. Their defaults already do this. Nixos can then override this with the module system.

One of the points of compiler-explorer is to check different compiler versions, and it seems like nix is very good at just that. I wouldn't love having to rely on tools outside nix, which kind of defeats the point.

Maybe the best approach would be to see if compiler-explorer allows to find the configuration files in a random folder via a parameter or a env var?

That could solve the issue for non-nixos users with home-package, so a home-manager module could use it (Or an user manually).
