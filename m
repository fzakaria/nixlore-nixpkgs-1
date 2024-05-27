From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] haskellPackages: GHC 9.10 fix, infrastructure improvements
Date: Mon, 27 May 2024 19:23:35 +0000
Message-ID: <315167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315167
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow up to #312934.

No package updates in this one since we have some mass-rebuild changes that need testing before we can land them.

~~Currently the eval is mostly cancelled on Hydra as we have a lot of builds for 23.11/24.05 scheduled at the moment.~~

- [ ] #318354
  - [ ] Backport https://github.com/NixOS/nixpkgs/commit/120f24202b4a0f0bf6986130ff15eef7c0609f50
  - [ ] Backport https://github.com/NixOS/nixpkgs/pull/315167/commits/482ab9206612494f4a34b38ded9fc919b7d1e31c
  - [ ] Backport d90232565e55e4bbdf0cfc93b7323f2fb84fe2c9
- [x] Backport #316157: #316232
- [x] Backport https://github.com/NixOS/nixpkgs/commit/69bdf62eb6620b2d8204a36c202b2b650cd577b3 (#314925)

Builds on [haskell-updates](https://hydra.nixos.org/jobset/nixpkgs/haskell-updates).

- [Eval with GHC_PACKAGE_PATH change](https://hydra.nixos.org/eval/1806559#tabs-now-fail)
- [Eval with justStaticExecutables change](https://hydra.nixos.org/eval/1806586#tabs-now-fail)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/315167
base-commit: 2c32ee395b21b9735d0c25490f080796e7d66abc
