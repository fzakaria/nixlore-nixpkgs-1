From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaPackages: refactor custom busted nlua checkPhases; {busted, nlua}: add meta.mainProgram
Date: Sun, 17 Nov 2024 17:04:27 +0000
Message-ID: <356736.rc1845534483@nixpkgs.nixlore.dev>
In-Reply-To: <356736.patch.5ddb51f4e9e3@nixpkgs.nixlore.dev>
References: <356736@nixpkgs.nixlore.dev> <356736.patch.5ddb51f4e9e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356736#discussion_r1845534483
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -534,22 +535,20 @@ in
> [...]
>    lz-n  = prev.lz-n.overrideAttrs(oa: {
>      doCheck = lua.luaversion == "5.1";
> -    nativeCheckInputs = [ final.nlua final.busted ];
>      checkPhase = ''
>        runHook preCheck
>        export HOME=$(mktemp -d)
> -      busted --lua=nlua
> +      ${lib.getExe final.busted} --lua=${lib.getExe final.nlua}

any reason to do so ? It makes the code more obscure and harder to copy/paste.
