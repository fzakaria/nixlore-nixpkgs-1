From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add `pnpmInstallHook`?
Date: Fri, 07 Jun 2024 06:20:23 +0000
Message-ID: <317927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317927
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing from:

- https://github.com/NixOS/nixpkgs/issues/231513

Which was fixed by:

- https://github.com/NixOS/nixpkgs/pull/290715 (by @Scrumplex :heart:)

This issue is dedicated to discussing whether we want a `buildPnpmPackage` nix function to be defined, or perhaps we want to have `pnpm.buildHook` and `pnpm.installHook` defined (along with `pnpm.configHook` which was added in https://github.com/NixOS/nixpkgs/pull/290715 ).

Currently, it seems that `npmHooks.npmBuildHook` and `npmHooks.npmInstallHook` which do a similar job, only they use `npm run build` and not `pnpm run build`. If eventually we'll decide we don't need new hooks for `pnpm`, we should at least document that `npmHooks` are a good alternative.  

There are some issues with `pnpm deploy` as mentioned by @NyCodeGHG in https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-2153323427 , so this should be taken in mind.

Another detail worth mentioning, is that for `bash-language-server`, which uses pnpm workspaces, the [docs](https://github.com/NixOS/nixpkgs/blob/52671145da36cb003d07d1b67c1bea40faa556b8/doc/languages-frameworks/javascript.section.md?plain=1#L397) are slightly in contrast to what works for that package, see https://github.com/NixOS/nixpkgs/pull/333701#issuecomment-2282292127 .

ccing other people involved: @Lord-Valen @dhess @teto .

---
GitHub: https://github.com/NixOS/nixpkgs/issues/317927
