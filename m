From: "uncenter" <47499684+uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amber-lang: init at 0.3.1-alpha
Date: Wed, 22 May 2024 18:03:38 +0000
Message-ID: <313747.patch.c2bb21e8d1a2@nixpkgs.nixlore.dev>
In-Reply-To: <313747@nixpkgs.nixlore.dev>
References: <313747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313747/commits/c2bb21e8d1a2418c314161a936ff7d35620a8868
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amber-lang/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/am/amber-lang/package.nix

diff --git a/pkgs/by-name/am/amber-lang/package.nix b/pkgs/by-name/am/amber-lang/package.nix
new file mode 100644
index 000000000000..2f9786f80585
--- /dev/null
+++ b/pkgs/by-name/am/amber-lang/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+let
+  version = "0.3.1-alpha";
+in
+rustPlatform.buildRustPackage {
+  pname = "amber-lang";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Ph0enixKM";
+    repo = "Amber";
+    rev = version;
+    hash = "sha256-VSlLPgoi+KPnUQJEb6m0VZQVs1zkxEnfqs3fAp8m1o4=";
+  };
+
+  cargoHash = "sha256-NzcyX/1yeFcI80pNxx/OTkaI82qyQFJW8U0vPbqSU7g=";
+
+  doCheck = false;
+
+  meta = {
+    description = "Amber the programming language compiled to bash";
+    homepage = "https://github.com/Ph0enixKM/Amber";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ uncenter ];
+    mainProgram = "amber";
+  };
+}
