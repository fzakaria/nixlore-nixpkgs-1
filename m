From: "hakutaku" <qq20099@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fofax: init at 0.1.47
Date: Mon, 19 Aug 2024 12:17:20 +0000
Message-ID: <335799.patch.b40d0751728d@nixpkgs.nixlore.dev>
In-Reply-To: <335799@nixpkgs.nixlore.dev>
References: <335799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335799/commits/b40d0751728dabbf389798e3e3e3e072f123afe9
X-GitHub-Login: 1235467
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fofax/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/fo/fofax/package.nix

diff --git a/pkgs/by-name/fo/fofax/package.nix b/pkgs/by-name/fo/fofax/package.nix
new file mode 100644
index 000000000000..35136520e9c9
--- /dev/null
+++ b/pkgs/by-name/fo/fofax/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "fofax";
+  version = "0.1.47";
+
+  src = fetchFromGitHub {
+    owner = "xiecat";
+    repo = "fofax";
+    rev = "v${version}";
+    hash = "sha256-DNidfQjehWn+/aFhfEHr2l39UVvCSv+5jNZyOLWxTbc=";
+  };
+
+  vendorHash = null;
+
+  modRoot = "cmd/fofax";
+
+  meta = {
+    description = "Command line query tool based on fofa.info API";
+    homepage = "https://github.com/xiecat/fofax";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ hakutaku ];
+    mainProgram = "fofax";
+  };
+}
