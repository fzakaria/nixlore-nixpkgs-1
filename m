From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-pam: init at unstable-2015-07-03
Date: Fri, 29 Dec 2023 18:02:29 +0000
Message-ID: <277393.rc1438358023@nixpkgs.nixlore.dev>
In-Reply-To: <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
References: <277393@nixpkgs.nixlore.dev> <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277393#discussion_r1438358023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,47 @@ rec {
> [...]
> +    };
> +
> +    # The makefile tries to link to `-llua<luaversion>`
> +    LUA_LIBS = "-llua";
> +
> +    buildInputs =
> +      (lib.lists.optional stdenv.isLinux linux-pam)
> +      ++ (lib.lists.optional stdenv.isDarwin openpam);

```suggestion
    buildInputs = lib.optional stdenv.isLinux linux-pam
      ++ lib.optional stdenv.isDarwin openpam;
```
lib.lists is an implementaion detail we shouldn't use. Also the () here are superfluous.
