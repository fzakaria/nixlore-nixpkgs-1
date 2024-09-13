From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lze: init at 0.1.1
Date: Fri, 13 Sep 2024 21:27:21 +0000
Message-ID: <339387.rc1759537791@nixpkgs.nixlore.dev>
In-Reply-To: <339387.patch.6b1aa6159ff2@nixpkgs.nixlore.dev>
References: <339387@nixpkgs.nixlore.dev> <339387.patch.6b1aa6159ff2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339387#discussion_r1759537791
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -544,6 +544,17 @@ in
> [...]
> +    doCheck = lua.luaversion == "5.1";
> +    nativeCheckInputs = [ final.nlua final.busted ];
> +    checkPhase = ''
> +      runHook preCheck
> +      export HOME=$(mktemp -d)
> +      busted --lua=nlua
> +      runHook postCheck
> +      '';

```suggestion
    '';
```
Here you go, this is my contribution to this work X)
