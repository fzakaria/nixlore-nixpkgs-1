From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Wed, 23 Apr 2025 13:15:32 +0000
Message-ID: <399404.rc2056032187@nixpkgs.nixlore.dev>
In-Reply-To: <399404.patch.b25eeeb6d8e4@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev> <399404.patch.b25eeeb6d8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#discussion_r2056032187
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -744,6 +752,116 @@ mkYarnPackage rec {
> [...]
> +
> +##### Patching upstream `package.json` or `yarn.lock` files {#javascript-yarnBerry-patching}
> +In case patching the upstream `package.json` or `yarn.lock` is needed, it's important to pass `finalAttrs.patches` to `fetchYarnBerryDeps` as well, so the patched variants are picked up (i.e. `inherit (finalAttrs) patches`.
> +
> +##### Missing hashes in the `yarn.lock` file {#javascript-yarnBerry-missing-hashes}
> +Unfortunately, `yarn.lock` files do not include hashes for optional/platform-specific dependencies. This is [by design](https://github.com/yarnpkg/berry/issues/6759).
> +
> +To accomodate for this, the `yarn-berry-fetcher missing-hashes` subcommand that can be used to produce all missing hashes. These are usually stored in a `missing-hashes.json` file, which needs to be passed to both the build itself, as well as the `fetchYarnBerryDeps` helper:

```suggestion
To compensate for this, the `yarn-berry-fetcher missing-hashes` subcommand can be used to produce all missing hashes. These are usually stored in a `missing-hashes.json` file, which needs to be passed to both the build itself, as well as the `fetchYarnBerryDeps` helper:
```
