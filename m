From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ant.hook: init, migrate a few packages
Date: Tue, 19 Nov 2024 21:33:48 +0000
Message-ID: <357162.c2486798097@nixpkgs.nixlore.dev>
In-Reply-To: <357162@nixpkgs.nixlore.dev>
References: <357162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357162#issuecomment-2486798097
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a Bash script which finds all packages which depend on `ant`[^1] and have an unset `buildPhase` (indicating that they use the stdenv default or use a build hook):
```
$ grep -Rl --include '*.nix' '\bant\b' pkgs/ | xargs grep -L 'buildPhase'
pkgs/applications/editors/eclipse/plugins.nix
pkgs/applications/editors/rstudio/default.nix
pkgs/applications/office/libreoffice/default.nix
pkgs/by-name/ap/apacheAnt/package.nix
pkgs/by-name/my/mysql_jdbc/package.nix
pkgs/by-name/po/polymake/package.nix
pkgs/data/themes/ant-theme/ant-bloody.nix
pkgs/data/themes/ant-theme/ant-nebula.nix
pkgs/data/themes/ant-theme/ant.nix
pkgs/development/compilers/jetbrains-jdk/jcef.nix
pkgs/development/haskell-modules/hackage-packages.nix
pkgs/development/libraries/gdal/default.nix
pkgs/development/libraries/libbluray/default.nix
pkgs/development/node-packages/node-packages.nix
pkgs/development/python-modules/openant/default.nix
pkgs/tools/filesystems/xtreemfs/default.nix
pkgs/tools/text/xml/jing-trang/default.nix
pkgs/top-level/all-packages.nix
```

[^1]: With false positives, like `ant-theme` and the benevolent `all-packages.nix`.
