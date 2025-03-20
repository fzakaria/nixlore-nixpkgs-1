From: "opsroller" <opsroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin"
Date: Thu, 20 Mar 2025 05:09:53 +0000
Message-ID: <391475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391475
X-GitHub-Login: opsroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#391407

This should be handled via proper MacOS apis, not some inline hack.

The changes merged introduce severe performance impacts when using emacs on battery. The FD_SETSIZE is a cheap way to fix the issues that few people have encountered when using Emacs + LSP, which points to the fact that the issue should be solved directly within the Emacs codebase and not NixPkgs.

Another reason to not go the route of FD_SETSIZE

https://threadreaderapp.com/thread/1723398619313603068.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/391475
base-commit: 32e152a7525a5fc2304c95b6f589a2925907e9b7
