From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tuistash: init at 0.7.1
Date: Sat, 10 May 2025 16:40:09 +0000
Message-ID: <405939.patch.46c91f1737fa@nixpkgs.nixlore.dev>
In-Reply-To: <405939@nixpkgs.nixlore.dev>
References: <405939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405939/commits/46c91f1737fa5bd333cb845cda747a968ac087e2
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuistash/package.nix | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/tu/tuistash/package.nix

diff --git a/pkgs/by-name/tu/tuistash/package.nix b/pkgs/by-name/tu/tuistash/package.nix
new file mode 100644
index 000000000000..957ee6f03c4e
--- /dev/null
+++ b/pkgs/by-name/tu/tuistash/package.nix
@@ -0,0 +1,29 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tuistash";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "edmocosta";
+    repo = "tuistash";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LWmH/xHvdiY6lC7gsRh2gX31b9Fh4fWekrVdQ++8moQ=";
+  };
+
+  cargoHash = "sha256-mLtzdWHC7HN+hju71WQQZ4nJDMzybEfjzckbfeu32Qo=";
+
+  meta = {
+    description = "Terminal User Interface for Logstash";
+    homepage = "https://github.com/edmocosta/tuistash";
+    changelog = "https://github.com/edmocosta/tuistash/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = [ lib.licenses.asl20 ];
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "tuistash";
+    platforms = lib.platforms.all;
+  };
+})
