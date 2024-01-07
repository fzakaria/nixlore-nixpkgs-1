From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-pam: init at unstable-2015-07-03
Date: Sun, 07 Jan 2024 17:04:12 +0000
Message-ID: <277393.rc1444040258@nixpkgs.nixlore.dev>
In-Reply-To: <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
References: <277393@nixpkgs.nixlore.dev> <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277393#discussion_r1444040258
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,45 @@ rec {
> [...]
> +      hash = "sha256-YlMZ5mM9Ij/9yRmgA0X1ahYVZMUx8Igj5OBvAMskqTg=";
> +      fetchSubmodules = true;
> +    };
> +
> +    # The makefile tries to link to `-llua<luaversion>`
> +    LUA_LIBS = "-llua";
> +
> +    buildInputs = lib.optional stdenv.isLinux linux-pam

not a policy, but I optionals is arguably less error prone than optional
