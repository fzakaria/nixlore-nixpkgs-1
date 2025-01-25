From: "david-r-cox" <david-r-cox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.magenta-nvim: init at 2025-01-24
Date: Sat, 25 Jan 2025 00:57:17 +0000
Message-ID: <376542.c2613685005@nixpkgs.nixlore.dev>
In-Reply-To: <376542@nixpkgs.nixlore.dev>
References: <376542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376542#issuecomment-2613685005
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Magenta requires running `npm install --frozen-lockfile` during install.

I'm not yet sure how to declare this.

One idea I had was to do it within `pkgs/applications/editors/vim/plugins/overrides.nix`, however, this isn't as straightforward as just running `npm install` in `buildPhase` because there's no network access during the build (for purity).

Another idea is to do something similar to what's done in `markdown-preview-nvim` but with `npm` instead of `yarn`:
```
  markdown-preview-nvim =
    let
      # We only need its dependencies `node-modules`.
      nodeDep = mkYarnModules rec {
        inherit (super.markdown-preview-nvim) pname version;
        packageJSON = ./markdown-preview-nvim/package.json;
        yarnLock = "${super.markdown-preview-nvim.src}/yarn.lock";
        offlineCache = fetchYarnDeps {
          inherit yarnLock;
          hash = "sha256-kzc9jm6d9PJ07yiWfIOwqxOTAAydTpaLXVK6sEWM8gg=";
        };
      };
    in
    super.markdown-preview-nvim.overrideAttrs {
      patches = [
        (replaceVars ./markdown-preview-nvim/fix-node-paths.patch {
          node = "${nodejs}/bin/node";
        })
      ];
      postInstall = ''
        ln -s ${nodeDep}/node_modules $out/app
      '';

      nativeBuildInputs = [ nodejs ];
      doInstallCheck = true;
      installCheckPhase = ''
        node $out/app/index.js --version
      '';
    };
```

There doesn't seem to be a `npm` equivalent to `mkYarnModules` though and AFIK there isn't a way to do this cleanly with `node2nix`.

Open to ideas.
