From: "Ole Mussmann" <gitlab+account@ole.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nps: init at 0.2.9
Date: Sun, 26 Jan 2025 13:45:46 +0000
Message-ID: <376969.patch.cd243f587417@nixpkgs.nixlore.dev>
In-Reply-To: <376969@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969/commits/cd243f58741708f9499e63a0820f24e4d8cb9b0f
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/nps/package.nix | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/np/nps/package.nix

diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
new file mode 100644
index 000000000000..4f167d1ac4f0
--- /dev/null
+++ b/pkgs/by-name/np/nps/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  nix,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nps";
+  version = "0.2.9";
+
+  src = fetchFromGitHub {
+    owner = "OleMussmann";
+    repo = "nps";
+    tag = "v${version}";
+    hash = "sha256-q/PkigsNAI7MCmeDFBMGuZJFXVL95pQCNOVhNvBH9dc=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-MThyvhzZXRM4l0K8csLDldMVKiDxKZ5EIFATGVpGpVc=";
+
+  nativeCheckInputs = [ nix ];
+
+  meta = {
+    description = "Cache the nix package list, query and sort results by relevance";
+    longDescription = ''
+      Find SEARCH_TERM in available nix packages and sort results by relevance.
+
+      List up to three columns, the latter two being optional:
+      PACKAGE_NAME  <PACKAGE_VERSION>  <PACKAGE_DESCRIPTION>
+
+      Matches are sorted by type. Show 'indirect' matches first, then 'direct' matches, and finally 'exact' matches.
+
+        indirect  fooSEARCH_TERMbar (SEARCH_TERM appears in any column)
+        direct    SEARCH_TERMbar (PACKAGE_NAME starts with SEARCH_TERM)
+        exact     SEARCH_TERM (PACKAGE_NAME is exactly SEARCH_TERM)
+    '';
+    changelog = "https://github.com/OleMussmann/nps/releases/tag/v${version}";
+    homepage = "https://github.com/OleMussmann/nps";
+    license = lib.licenses.mit;
+    mainProgram = "nps";
+    maintainers = with lib.maintainers; [ olemussmann ];
+    platforms = lib.platforms.all;
+  };
+}
