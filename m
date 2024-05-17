From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 16:23:48 +0000
Message-ID: <312465.r2063872559@nixpkgs.nixlore.dev>
In-Reply-To: <312465@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#pullrequestreview-2063872559
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, sorry, one more (bigger) thing.

This is incurring IFD, I believe (that's why ofborg is failing). If you want to go through with `mkYarnPackage`, I believe you'll have to use `fetchYarnDeps` instead of `yarnLock` directly.

But I noticed upstream has a shrinkwrap, you should use `buildNpmPackage` with it instead of generating and vendoring a yarn lock. Here's how to.

PS: for `buildNpmPackage`, `nix-update-script` just works(tm). Simply add this:
```
  passthru.updateScript = nix-update-script { };
```
