From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lua-pam: init at unstable-2015-07-03
Date: Wed, 10 Jan 2024 16:18:15 +0000
Message-ID: <277393.rc1447613999@nixpkgs.nixlore.dev>
In-Reply-To: <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
References: <277393@nixpkgs.nixlore.dev> <277393.patch.775b3f758598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277393#discussion_r1447613999
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -59,6 +59,45 @@ rec {
> [...]
> +
> +      install -Dm755 pam.so $out/lib/lua/${lua.luaversion}/pam.so
> +
> +      runHook postInstall
> +    '';
> +
> +    # The package does not build with lua 5.4 or luaJIT
> +    disabled = luaAtLeast "5.4" || isLuaJIT;

disabled is actually meta.broken. You might as well assign it there.
