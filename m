From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "lib/modules: disallow setting config, options in specialArgs of evalModules"
Date: Tue, 18 Mar 2025 17:03:39 +0000
Message-ID: <391017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391017
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#388834

Unfortunately the option docs generator passes `options` in `specialArgs` and that broke.

This wasn't caught by CI. It seems the documentation was not built. That would have revealed the problem early

cc
@Mic92 @infinisil  

@eclairevoyant can you re-create the PR original only for `config` ? It seems forbidding to pass `options`  in specialArgs must be considered in a follow up pr.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391017
base-commit: ae91b2702c77f69df26f4ba28c40ae3ba39ba72d
