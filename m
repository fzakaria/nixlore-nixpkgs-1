From: "Shringe" <dashingkoso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] protonhax: init at 1.0.5
Date: Wed, 01 Jan 2025 05:07:26 +0000
Message-ID: <369861.patch.ab1204628587@nixpkgs.nixlore.dev>
In-Reply-To: <369861@nixpkgs.nixlore.dev>
References: <369861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369861/commits/ab12046285875037126ee2cc7fab527f1336024d
X-GitHub-Login: Shringe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protonhax/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/pr/protonhax/package.nix

diff --git a/pkgs/by-name/pr/protonhax/package.nix b/pkgs/by-name/pr/protonhax/package.nix
new file mode 100644
index 000000000000..eb7404287280
--- /dev/null
+++ b/pkgs/by-name/pr/protonhax/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation {
+  pname = "protonhax";
+  version = "1.0.5";
+
+  src = fetchFromGitHub {
+    owner = "jcnils";
+    repo = "protonhax";
+    rev = "922a7bbade5a93232b3152cc20a7d8422db09c31";
+    hash = "sha256-5G4MCWuaF/adSc9kpW/4oDWFFRpviTKMXYAuT2sFf9w=";
+  };
+
+  meta = {
+    description = "Run programs inside your game proton's environment";
+    homepage = "https://github.com/jcnils/protonhax";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ shringe ];
+    mainProgram = "protonhax";
+    platforms = lib.platforms.all;
+  };
+
+  buildInputs = [ bash ];
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp protonhax $out/bin/protonhax
+
+    wrapProgram $out/bin/protonhax \
+      --prefix PATH : ${lib.makeBinPath [ bash ]}
+  '';
+}
