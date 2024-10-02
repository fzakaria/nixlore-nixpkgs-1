From: =?utf-8?q?Sergio_Migu=C3=A9ns_Iglesias?= <sergio@lony.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdiary: init at v0.1.0
Date: Wed, 02 Oct 2024 09:29:36 +0000
Message-ID: <345894.patch.0a89d2432afe@nixpkgs.nixlore.dev>
In-Reply-To: <345894@nixpkgs.nixlore.dev>
References: <345894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345894/commits/0a89d2432afe50cab61b5758b91c3f2fee95f8b5
X-GitHub-Login: lonyelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rd/rdiary/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/rd/rdiary/package.nix

diff --git a/pkgs/by-name/rd/rdiary/package.nix b/pkgs/by-name/rd/rdiary/package.nix
new file mode 100644
index 000000000000..d508ef6a943f
--- /dev/null
+++ b/pkgs/by-name/rd/rdiary/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "rdiary";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "lonyelon";
+    repo = "rdiary";
+    rev = "v0.1.0";
+    hash = "sha256-N6wyZdo3CL57DzzRx3Rc4iYwlUyrTYPJOaBLVKzSwUw=";
+  };
+
+  cargoHash = "sha256-HfXIq1auLdIhspQNnb8V2/AgBmpaaC15CcqTbPDDaUA=";
+
+  meta = {
+    description = "Very simple diary writer";
+    homepage = "https://github.com/lonyelon/rdiary";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ lonyelon ];
+  };
+}
