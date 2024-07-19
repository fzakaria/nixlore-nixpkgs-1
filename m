From: "Luca Saclet" <thesnowbox@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotree: init at 0.2.0
Date: Fri, 19 Jul 2024 09:50:12 +0000
Message-ID: <328387.patch.9026772ba442@nixpkgs.nixlore.dev>
In-Reply-To: <328387@nixpkgs.nixlore.dev>
References: <328387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328387/commits/9026772ba4427e82fadff87d4613a5d4ed636df1
X-GitHub-Login: schnow265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotree/package.nix | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/go/gotree/package.nix

diff --git a/pkgs/by-name/go/gotree/package.nix b/pkgs/by-name/go/gotree/package.nix
new file mode 100644
index 000000000000..b13dc4a0773b
--- /dev/null
+++ b/pkgs/by-name/go/gotree/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gotree";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "elbachir-one";
+    repo = "gt";
+    rev = "v${version}";
+    hash = "sha256-baK2pA+jVTeMy06jrn2VrQZUsMCf7wpX7gX8mnnDh3A=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Display a tree of files and directories";
+    homepage = "https://github.com/elbachir-one/gt";
+    changelog = "https://github.com/elbachir-one/gt/releases/tag/v${version}";
+    license = lib.licenses.bsd3;
+    mainProgram = "gt";
+    maintainers = with lib.maintainers; [ schnow265 ];
+  };
+}
