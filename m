From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-newt: rename from newt-go
Date: Tue, 24 Jun 2025 11:28:15 +0000
Message-ID: <419531.patch.2e01b37e2efe@nixpkgs.nixlore.dev>
In-Reply-To: <419531@nixpkgs.nixlore.dev>
References: <419531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419531/commits/2e01b37e2efe43e42ec16f57312ae99535c5f7b8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newt is part of the Fossorial stack. It only makes sense that it is also prefixed by `fosrl-`.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/fo/fosrl-newt/package.nix | 49 ++++++++++++++++++++++++++
 pkgs/by-name/ne/newt-go/package.nix    | 45 -----------------------
 pkgs/top-level/aliases.nix             |  1 +
 3 files changed, 50 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fo/fosrl-newt/package.nix
 delete mode 100644 pkgs/by-name/ne/newt-go/package.nix

diff --git a/pkgs/by-name/fo/fosrl-newt/package.nix b/pkgs/by-name/fo/fosrl-newt/package.nix
new file mode 100644
index 000000000000..681fc54f961d
--- /dev/null
+++ b/pkgs/by-name/fo/fosrl-newt/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "newt";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "fosrl";
+    repo = "newt";
+    tag = version;
+    hash = "sha256-EXMAPIxSK3H2w7jHSGAfxL9wWR8kGloh6oO+/Eo7+Vc=";
+  };
+
+  vendorHash = "sha256-Yc5IXnShciek/bKkVezkAcaq47zGiZP8vUHFb9p09LI=";
+
+  postPatch = ''
+    substituteInPlace main.go \
+      --replace-fail "replaceme" "${version}"
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "-version" ];
+
+  meta = {
+    description = "Tunneling client for Pangolin";
+    homepage = "https://github.com/fosrl/newt";
+    changelog = "https://github.com/fosrl/newt/releases/tag/${src.tag}";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [
+      fab
+      jackr
+      sigmasquadron
+    ];
+    mainProgram = "newt";
+  };
+}
diff --git a/pkgs/by-name/ne/newt-go/package.nix b/pkgs/by-name/ne/newt-go/package.nix
deleted file mode 100644
index 05b6a60a2eec..000000000000
--- a/pkgs/by-name/ne/newt-go/package.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-buildGoModule rec {
-  pname = "newt";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "fosrl";
-    repo = "newt";
-    tag = version;
-    hash = "sha256-EXMAPIxSK3H2w7jHSGAfxL9wWR8kGloh6oO+/Eo7+Vc=";
-  };
-
-  vendorHash = "sha256-Yc5IXnShciek/bKkVezkAcaq47zGiZP8vUHFb9p09LI=";
-
-  postPatch = ''
-    substituteInPlace main.go \
-      --replace-fail "replaceme" "${version}"
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "-version" ];
-
-  meta = {
-    description = "Tunneling client for Pangolin";
-    homepage = "https://github.com/fosrl/newt";
-    changelog = "https://github.com/fosrl/newt/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "newt";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4c40dac8e6d4..dbd60f8c157d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1332,6 +1332,7 @@ mapAliases {
   netbox_3_3 = throw "netbox 3.3 series has been removed as it was EOL"; # Added 2023-09-02
   netbox_3_5 = throw "netbox 3.5 series has been removed as it was EOL"; # Added 2024-01-22
   netbox_3_7 = throw "netbox 3.7 series has been removed as it was EOL"; # Added 2025-04-23
+  newt-go = fosrl-newt; # Added 2025-06-24
   nextcloud29 = throw ''
     Nextcloud v29 has been removed from `nixpkgs` as the support for is dropped
     by upstream in 2025-04. Please upgrade to at least Nextcloud v30 by declaring
