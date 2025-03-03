From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: change shared_preload_libraries to list only type to allow merging
Date: Mon, 03 Mar 2025 18:52:45 +0000
Message-ID: <386804.patch.fcafdc2cbcad@nixpkgs.nixlore.dev>
In-Reply-To: <386804@nixpkgs.nixlore.dev>
References: <386804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386804/commits/fcafdc2cbcad752298a49927dd171513cadb1be2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't find a way to allow this to be merged and still be a coercedTo
str as that would always add trailing commas for empty lists.
---
 nixos/doc/manual/release-notes/rl-2505.section.md | 2 ++
 nixos/modules/services/databases/postgresql.nix   | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 06345d9e2e16..760f0e3881d8 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -206,6 +206,8 @@
 
   - `pytestFlagsArray` and `unittestFlagsArray` are kept for compatibility purposes. They continue to be Bash-expanded before concatenated. This compatibility layer will be removed in future releases.
 
+- The PostgreSQL module no longer accepts a strings as `services.postgresql.settings.shared_preload_libraries` and now only lists to properly merge the setting.
+
 - `strawberry` has been updated to 1.2, which drops support for the VLC backend and Qt 5. The `strawberry-qt5` package
   and `withGstreamer`/`withVlc` override options have been removed due to this.
 
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 7963b4152fe6..51c8271a824d 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -439,7 +439,8 @@ in
             ]);
             options = {
               shared_preload_libraries = mkOption {
-                type = nullOr (coercedTo (listOf str) (concatStringsSep ", ") str);
+                type = nullOr (listOf str);
+                apply = x: if lib.isList x then concatStringsSep "," x else x;
                 default = null;
                 example = literalExpression ''[ "auto_explain" "anon" ]'';
                 description = ''
