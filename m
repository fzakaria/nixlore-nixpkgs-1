From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoekt: unstable-2022-11-09 -> 0-unstable-2024-09-05
Date: Sun, 08 Sep 2024 23:37:39 +0000
Message-ID: <340626.patch.2058db7fda72@nixpkgs.nixlore.dev>
In-Reply-To: <340626@nixpkgs.nixlore.dev>
References: <340626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340626/commits/2058db7fda72a83baa1d7966f3d4f24e9081f171
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also incorporate `nix-update-script`, so the update robot can prevent future
bitrotting (there are no stable release tags at all.)

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/by-name/zo/zoekt/package.nix | 41 +++++++++++++++++++++++++++++++
 pkgs/tools/text/zoekt/default.nix | 35 --------------------------
 pkgs/top-level/all-packages.nix   |  4 ---
 3 files changed, 41 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/zo/zoekt/package.nix
 delete mode 100644 pkgs/tools/text/zoekt/default.nix

diff --git a/pkgs/by-name/zo/zoekt/package.nix b/pkgs/by-name/zo/zoekt/package.nix
new file mode 100644
index 000000000000..afc6e099c0ad
--- /dev/null
+++ b/pkgs/by-name/zo/zoekt/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, git
+, nix-update-script
+}:
+
+buildGoModule {
+  pname = "zoekt";
+  version = "0-unstable-2024-09-05";
+
+  src = fetchFromGitHub {
+    owner = "sourcegraph";
+    repo = "zoekt";
+    rev = "35dda3e212b7d7fb0df43dcbd88eb7a7b49ad9d8";
+    hash = "sha256-YdInCAq7h7iC1sfMekLgxqu3plUHr5Ku6FxyPKluQzw=";
+  };
+
+  vendorHash = "sha256-GPeMRL5zWVjJVYpFPnB211Gfm/IaqisP1s6RNaLvN6M=";
+
+  nativeCheckInputs = [
+    git
+  ];
+
+  preCheck = ''
+    export HOME=`mktemp -d`
+    git config --global --replace-all protocol.file.allow always
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version" "branch" ];
+  };
+
+  meta = {
+    description = "Fast trigram based code search";
+    homepage = "https://github.com/sourcegraph/zoekt";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    mainProgram = "zoekt";
+  };
+}
diff --git a/pkgs/tools/text/zoekt/default.nix b/pkgs/tools/text/zoekt/default.nix
deleted file mode 100644
index 293ad7a0954c..000000000000
--- a/pkgs/tools/text/zoekt/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, git
-}:
-buildGoModule {
-  pname = "zoekt";
-  version = "unstable-2022-11-09";
-
-  src = fetchFromGitHub {
-    owner = "sourcegraph";
-    repo = "zoekt";
-    rev = "c4b18d3b44da94b3e7c9c94467d68c029666bb86";
-    hash = "sha256-QtwOiBxBeFkhRfH3R2fP72b05Hc4+zt9njqCNVcprZ4=";
-  };
-
-  vendorHash = "sha256-DiAqFJ8E5V0/eHztm92WVrf1XGPXmmOaVXaWHfQMn2k=";
-
-  nativeCheckInputs = [
-    git
-  ];
-
-  preCheck = ''
-    export HOME=`mktemp -d`
-    git config --global --replace-all protocol.file.allow always
-  '';
-
-  meta = {
-    description = "Fast trigram based code search";
-    homepage = "https://github.com/sourcegraph/zoekt";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    mainProgram = "zoekt";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bbdbc2d00bcc..73840f69aaea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7440,10 +7440,6 @@ with pkgs;
 
   zeekscript = callPackage ../tools/security/zeekscript { };
 
-  zoekt = callPackage ../tools/text/zoekt {
-    buildGoModule = buildGo121Module;
-  };
-
   zonemaster-cli = perlPackages.ZonemasterCLI;
 
   zotero-translation-server = callPackage ../tools/misc/zotero-translation-server { };
