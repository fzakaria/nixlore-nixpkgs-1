From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plutovg: init at 1.0.0
Date: Tue, 15 Apr 2025 20:00:46 +0000
Message-ID: <398966.patch.623ff0f88e7c@nixpkgs.nixlore.dev>
In-Reply-To: <398966@nixpkgs.nixlore.dev>
References: <398966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398966/commits/623ff0f88e7c37b5b9c24ed855e83bfda8d82c6c
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plutovg/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pl/plutovg/package.nix

diff --git a/pkgs/by-name/pl/plutovg/package.nix b/pkgs/by-name/pl/plutovg/package.nix
new file mode 100644
index 000000000000..88b1d186081a
--- /dev/null
+++ b/pkgs/by-name/pl/plutovg/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plutovg";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "sammycage";
+    repo = "plutovg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xNWwACKGU5UIJviVZ3wU4GMuRxKn/rR8jBsZQpZiFZ8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    homepage = "https://github.com/sammycage/plutovg/";
+    changelog = "https://github.com/sammycage/plutovg/releases/tag/v${finalAttrs.version}";
+    description = "Tiny 2D vector graphics library in C";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.eymeric ];
+  };
+})
