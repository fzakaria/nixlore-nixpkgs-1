From: "Will Bush" <will.g.bush@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] check-by-name: Update .envrc to remove deprecated command
Date: Sat, 16 Mar 2024 02:45:08 +0000
Message-ID: <296324.patch.d7750c43b281@nixpkgs.nixlore.dev>
In-Reply-To: <296324@nixpkgs.nixlore.dev>
References: <296324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296324/commits/d7750c43b2813e13078d1966654092c0a377fdb1
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the following warning:

```
direnv: `nix_direnv_watch_file` is deprecated - use `watch_file`
```

Which seems to come from here:

https://github.com/nix-community/nix-direnv/blob/6455f38a8dcf731dccd69aabef3f85ac962bfa8d/direnvrc#L207

Seems this check is no longer needed

check-by-name: Remove check from .envrc

Co-authored-by: Silvan Mosberger <github@infinisil.com>
---
 pkgs/test/nixpkgs-check-by-name/.envrc | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/.envrc b/pkgs/test/nixpkgs-check-by-name/.envrc
index 4555ccf0921f..1d953f4bd735 100644
--- a/pkgs/test/nixpkgs-check-by-name/.envrc
+++ b/pkgs/test/nixpkgs-check-by-name/.envrc
@@ -1,7 +1 @@
-if has nix_direnv_watch_file; then
-  nix_direnv_watch_file default.nix shell.nix
-else
-  watch_file default.nix shell.nix
-fi
-
 use nix
