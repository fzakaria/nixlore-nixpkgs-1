From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] typescript-language-server: fix requires typescript
Date: Mon, 22 Jul 2024 05:20:25 +0000
Message-ID: <329074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329074
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

typescript-language-server had an [override in node packages](https://github.com/NixOS/nixpkgs/blob/63d37ccd2d178d54e7fb691d7ec76000740ea24a/pkgs/development/node-packages/overrides.nix#L376-L381) that used lndir to provide the typescript dependency. When typescript-language-server was moved, this was not included. Thus, neovim fails to load typescript-language-server unless you add it back yourself with overrideAttrs like this

```nix
          (typescript-language-server.overrideAttrs (prev: {
            postInstall = ''
              ${prev.postInstall or ""}
              ${pkgs.xorg.lndir}/bin/lndir ${pkgs.typescript} $out
            '';
          }))
```

This change adds it back to upstream like it was before the move. Setting tsserver.path in config or installing typescript dependency some other way does not seem to work (outside of using the actual npm command with --cache to install it to a user directory and then setting tsserver.path to that user directory which is.... not ideal), so this is the only way to do it.

@MarcelCoding

---
GitHub: https://github.com/NixOS/nixpkgs/pull/329074
base-commit: 3a6785efdb7b7412208e356b4064278aff90c6e2
