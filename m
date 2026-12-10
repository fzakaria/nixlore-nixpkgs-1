From: "PierreBorine" <git@thecakeis.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaziPlugins.restore: remove as deprecated
Date: Thu, 10 Dec 2026 01:06:50 +0000
Message-ID: <600115.patch.d8918f763a79@nixpkgs.nixlore.dev>
In-Reply-To: <600115@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115/commits/d8918f763a7974b307a97d4ca1b9f21f09ae64a8
X-GitHub-Login: PierreBorine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed because the upstream project was officially deprecated on
2026-09-08
---
 pkgs/by-name/ya/yazi/plugins/aliases.nix      |  1 +
 .../ya/yazi/plugins/restore/default.nix       | 23 -------------------
 2 files changed, 1 insertion(+), 23 deletions(-)
 delete mode 100644 pkgs/by-name/ya/yazi/plugins/restore/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/aliases.nix b/pkgs/by-name/ya/yazi/plugins/aliases.nix
index 3a32c1344083..5cf5d4cf1756 100644
--- a/pkgs/by-name/ya/yazi/plugins/aliases.nix
+++ b/pkgs/by-name/ya/yazi/plugins/aliases.nix
@@ -9,5 +9,6 @@ let
 in
 mapAliases {
   # keep-sorted start block=yes
+  restore = throw "'yaziPlugins.restore' has been removed as the upstream project was deprecated on 2026-09-08"; # added 2026-12-10
   # keep-sorted end
 }
diff --git a/pkgs/by-name/ya/yazi/plugins/restore/default.nix b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
deleted file mode 100644
index 2ff1df18bd8e..000000000000
--- a/pkgs/by-name/ya/yazi/plugins/restore/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  mkYaziPlugin,
-}:
-mkYaziPlugin {
-  pname = "restore.yazi";
-  version = "0-unstable-2026-09-08";
-
-  src = fetchFromGitHub {
-    owner = "boydaihungst";
-    repo = "restore.yazi";
-    rev = "864dd054e0c8029dc90e8a62067945cf053d6533";
-    hash = "sha256-HRnHjCTvcuX0R2uDQQRqCF8sWtIquSyt8veSgk7MTqk=";
-  };
-
-  meta = {
-    description = "Undo/Recover trashed files/folders";
-    homepage = "https://github.com/boydaihungst/restore.yazi";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ khaneliman ];
-  };
-}
