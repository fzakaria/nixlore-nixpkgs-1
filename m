From: "Anninzy" <Anninzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Sun, 06 Apr 2025 10:20:28 +0000
Message-ID: <395892.rc2030106084@nixpkgs.nixlore.dev>
In-Reply-To: <395892.rc2030079453@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.rc2030079453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2030106084
X-GitHub-Login: Anninzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    repo = "luau-lsp";
> +    tag = finalAttrs.version;
> +    hash = "sha256-MX5jXkSxfN7IqY3kvlAKiimFecsuvCnCQ0QegISvAxE=";
> +    fetchSubmodules = true;
> +  };
> +
> +  # https://github.com/JohnnyMorganz/luau-lsp/issues/743#issuecomment-2293315812
> +  patches = [ ./cmakelists.patch ];

That didn't seem to work
```
cmake flags: ... -DCMAKE_CXX_FLAGS_RELEASE:STRING=-Wno-error
...
cc1plus: all warnings being treated as errors
```
