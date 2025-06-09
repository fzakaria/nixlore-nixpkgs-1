From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/man-db:_fix_cross=E2=80=90compilation?=
Date: Mon, 09 Jun 2025 15:48:21 +0000
Message-ID: <415044.c2956188888@nixpkgs.nixlore.dev>
In-Reply-To: <415044@nixpkgs.nixlore.dev>
References: <415044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415044#issuecomment-2956188888
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppose we can make

```
package = lib.makePackageOption pkgs.__splicedPackages "man-db";
```

And then

```
if package ? __spliced then package.__spliced.buildBuild else package
```

Would probably achieve the same effect. But yeah it's ugly.

If we have had https://github.com/NixOS/nixpkgs/pull/349316 we can extract `buildPackages` without that prefix, like ideally

```
lib.derivations.getBuildBuild cfg.package
```

without `package` from `__splicedPackages`.

Anyways, your fix is good enough for this scenario.
