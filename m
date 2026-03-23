From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: load all neovim plugin dependencies during the checkPhase
Date: Mon, 23 Mar 2026 16:04:18 +0000
Message-ID: <352742.c4111763876@nixpkgs.nixlore.dev>
In-Reply-To: <352742@nixpkgs.nixlore.dev>
References: <352742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352742#issuecomment-4111763876
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim infra can now compute LUA_PATH at eval time see  pkgs/applications/editors/neovim/plugin-submodule.nix

```
  luaDependencies =
        let
          op = acc: p: acc ++ (p.plugin.requiredLuaModules or [ ]);
        in
        lib.foldl' op [ ] pluginsNormalized;
```

so we should add this to LUA_PATH when `doCheck = true`
