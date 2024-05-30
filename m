From: =?utf-8?q?R=C3=A9my_Huet?= <remy.huet@hds.utc.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] homer: init at 24.04.1
Date: Thu, 30 May 2024 06:43:28 +0000
Message-ID: <315813.patch.b7d4c8ed8527@nixpkgs.nixlore.dev>
In-Reply-To: <315813@nixpkgs.nixlore.dev>
References: <315813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315813/commits/b7d4c8ed85274ee9fec29265ec75c3a4e3a44e13
X-GitHub-Login: huetremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homer/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ho/homer/package.nix

diff --git a/pkgs/by-name/ho/homer/package.nix b/pkgs/by-name/ho/homer/package.nix
new file mode 100644
index 000000000000..f72d807e0ebf
--- /dev/null
+++ b/pkgs/by-name/ho/homer/package.nix
@@ -0,0 +1,46 @@
+{ stdenvNoCC, lib, buildNpmPackage, fetchFromGitHub, nodejs, pnpm_8 }:
+stdenvNoCC.mkDerivation rec {
+  pname = "homer";
+  version = "24.04.1";
+
+  src = fetchFromGitHub {
+    owner = "bastienwirtz";
+    repo = "homer";
+    rev = "v${version}";
+    hash = "sha256-QGBOvP2EAs9tEziksWRT6Pw5dl76MpzSlNFoCjWExgk=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_8.configHook
+  ];
+
+  pnpmDeps = pnpm_8.fetchDeps {
+    inherit pname version src;
+    hash = "sha256-Qfvp7Zpd+/nv8ILmeXi79QfV94an9BxH6Xwk/epT26M=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    cp -R ./dist/* $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A full static html/js dashboard, based on a simple yaml configuration file";
+    license = licenses.asl20;
+    maintainers = [ maintainers.huetremy ];
+    homepage = "https://github.com/bastienwirtz/homer";
+  };
+}
