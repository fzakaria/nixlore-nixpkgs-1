From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:24:28 +0000
Message-ID: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I packaged [vim-language-server](https://github.com/NixOS/nixpkgs/pull/296847) with `mkYarnPackage`, first time I ever used this Nix function. I noticed after reading the source code and the docs, that there is no `buildPhase` defined by default, whereas `buildNpmPackage` runs `npm run build` by default.

For `mkYarnPackage`, the default `buildPhase` I'd expect it to run is:

```
yarn --offline build
```

According to a simple `git grep` survey I did with:

```
git grep -l -E 'yarn( --offline| run)* build' $(git grep -l -- 'mkYarnPackage' | grep -v yarn2nix/default.nix | grep -v doc/ | grep -v all-packages.nix) | wc -l
```

There are 37 files using `mkYarnPackage`. `21` of them are running some form of `yarn build`, and hence probably could have package these packages with a better experience with that default `buildPhase`.

ccing people I found with `git blame` who touched `mkYarnPackage` before: @happysalada @WilliButz @yu-re-ka

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296856
