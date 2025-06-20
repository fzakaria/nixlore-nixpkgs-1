From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua51Packages.rocks-dev-nvim: run tests
Date: Fri, 20 Jun 2025 13:17:24 +0000
Message-ID: <417200.rc2158965904@nixpkgs.nixlore.dev>
In-Reply-To: <417200.patch.52a09ffa4651@nixpkgs.nixlore.dev>
References: <417200@nixpkgs.nixlore.dev> <417200.patch.52a09ffa4651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417200#discussion_r2158965904
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -949,6 +949,20 @@ in
> [...]
> +    doCheck = true;
> +    nativeCheckInputs = [
> +      final.nlua
> +      final.busted
> +    ];
> +    checkPhase = ''
> +      runHook preCheck
> +      busted spec

Perhaps this should be `busted --lua=nlua`?
(See the build failure in #418045)
