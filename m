From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper: init at 0.9.5
Date: Sun, 18 Aug 2024 18:44:04 +0000
Message-ID: <335659.patch.cd15dea2e2a7@nixpkgs.nixlore.dev>
In-Reply-To: <335659@nixpkgs.nixlore.dev>
References: <335659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335659/commits/cd15dea2e2a7f6f724a6bebccd63ef2507960e97
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harper/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ha/harper/package.nix

diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
new file mode 100644
index 000000000000..e09609e1cf14
--- /dev/null
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "harper";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "elijah-potter";
+    repo = "harper";
+    rev = "v${version}";
+    hash = "sha256-Tk2YOY9myAGHrNTpgwyqo+P6gGQ+2cpKAJbsA3ZfhUA=";
+  };
+
+  cargoHash = "sha256-9ITfjrtc8LPQ3u3G59xESzqky/PCiea5mJiTIiEAmSA=";
+
+  meta = {
+    description = "Grammar Checker for Developers";
+    homepage = "https://github.com/elijah-potter/harper";
+    changelog = "https://github.com/elijah-potter/harper/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ pbsds ];
+    mainProgram = "harper-cli";
+  };
+}
