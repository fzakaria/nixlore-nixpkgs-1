From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 12:01:51 +0000
Message-ID: <290706.rc1508890648@nixpkgs.nixlore.dev>
In-Reply-To: <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1508890648
X-GitHub-Login: katrinafyi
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

I think configuration of the compilers is better suited to a Nixos module. This will let users configure these without recompiling the package.
