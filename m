From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nodePackages.jsonlint,luaPackages.luacheck}: add meta.mainProgram
Date: Sat, 23 Nov 2024 12:57:09 +0000
Message-ID: <358173.rc1855190208@nixpkgs.nixlore.dev>
In-Reply-To: <358173.patch.f176d9b7b6c8@nixpkgs.nixlore.dev>
References: <358173@nixpkgs.nixlore.dev> <358173.patch.f176d9b7b6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358173#discussion_r1855190208
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -302,6 +302,10 @@ in
>      ];
>    });
>  
> +  luacheck = prev.luacheck.overrideAttrs (oa: {
> +    meta.mainProgram = "luacheck";

```suggestion
    meta = oa.meta // {
      mainProgram = "luacheck";
    };
```

otherwise we lose the other meta attributes like `meta.description`, `meta.homepage`, etc.
