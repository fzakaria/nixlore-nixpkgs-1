From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Wed, 05 Mar 2025 17:40:14 +0000
Message-ID: <381224.rc1981880473@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976260399@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976260399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1981880473
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    name = "debian-testing-${debianArch}";
> +    fullName = "Debian testing (${debianArch})";
> +    debs =
> +      {
> +        amd64 = import ./deb-closure-amd64.nix { inherit fetchurl; };
> +        arm64 = import ./deb-closure-arm64.nix { inherit fetchurl; };
> +      }
> +      .${debianArch};

That's not syntax error. It's runtime error. This works perfectly fine in repl: `let x = "foo"; in if false then { a = 2; }.${x} else 3`.
