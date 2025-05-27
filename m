From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-render-docs/redirects: implement mass move of identifiers
Date: Tue, 27 May 2025 14:35:44 +0000
Message-ID: <411426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411426
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a crude first attempt at piping erronous identifiers from nrd to the redirects utility. Ideally, nrd could be more modular to simplify reusing its parsing for these purposes, but this does the trick for the time being.

Example:
nix-build ./nixos/release.nix -A manual.x86_64-linux 2>&1 | redirects mass-move-content "new-path.html"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/411426
base-commit: 6c76fd5f512e3225ecff578ded7cbe74347253cc
