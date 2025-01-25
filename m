From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building a crate that contains dangling symlinks fails
Date: Sat, 25 Jan 2025 06:28:22 +0000
Message-ID: <376590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376590
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [cp](https://github.com/NixOS/nixpkgs/blob/607aeee18d5c4de0cddfdfbebd595930051c9618/pkgs/build-support/rust/import-cargo-lock.nix#L194) fails if the `tree` contains symlinks that cannot be derefenced (`-L`).

A real world use case can be found at https://github.com/NixOS/nixpkgs/pull/361181.

This allows to work around the issue:

```diff
diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index e88931d0f383..5613248b4959 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -149,6 +149,10 @@ let
               inherit (gitParts) url;
               rev = gitParts.sha; # The commit SHA is always available.
               sha256 = gitShaOutputHash.${gitParts.sha};
+              postFetch = ''
+                # Find and remove dangling symlinks.
+                find $out -xtype l -print -delete
+              '';
             }
           else if allowBuiltinFetchGit then
             builtins.fetchGit {
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376590
