From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maintainers/scripts/update: default to nix-update-script
Date: Sat, 12 Apr 2025 12:38:48 +0000
Message-ID: <398131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398131
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen plenty of additions of `passthru.updateScript = nix-update-script { }` in the past, where the only reason seemed to be, to make the maintainer-update-script work with it.

How about we default to that instead?

This means you'd need to opt-out for some packages explicitly, as shown in the second commit for example. Breakage would be restricted to those running the update scripts, though.

Upside: We don't need to add those updateScripts in packages manually anymore...

Recent examples:
- https://github.com/NixOS/nixpkgs/pull/397517#discussion_r2039948993 @FliegendeWurst 
- https://github.com/NixOS/nixpkgs/pull/393419#discussion_r2031622424 @JohnRTitor @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398131
base-commit: 4a610ef5776b37616429a7c9f13666f1f65d5387
