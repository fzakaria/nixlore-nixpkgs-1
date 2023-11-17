From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smlfut: init at 1.1.0
Date: Fri, 17 Nov 2023 12:43:24 +0000
Message-ID: <268106.patch.2d2ddb83ba9e@nixpkgs.nixlore.dev>
In-Reply-To: <268106@nixpkgs.nixlore.dev>
References: <268106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268106/commits/2d2ddb83ba9eecf85d339c11cdc8cfb5d919dc6a
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smlfut/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sm/smlfut/package.nix

diff --git a/pkgs/by-name/sm/smlfut/package.nix b/pkgs/by-name/sm/smlfut/package.nix
new file mode 100644
index 000000000000..7bb3c7c05f2a
--- /dev/null
+++ b/pkgs/by-name/sm/smlfut/package.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitHub, mlton, futhark }:
+
+stdenv.mkDerivation rec {
+  pname = "smlfut";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "diku-dk";
+    repo = "smlfut";
+    rev = "v${version}";
+    hash = "sha256-Ta0nCVD8N1k88sCdN4RhcugBgkQE7NdclCUtubgS6HM=";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ mlton ];
+
+  env.MLCOMP = "mlton";
+
+  installFlags = ["PREFIX=$(out)"];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ futhark ];
+
+  checkTarget = "run_test";
+
+  meta = with lib; {
+    description = "Allow SML programs to call Futhark programs";
+    homepage = "https://github.com/diku-dk/smlfut";
+    license = licenses.gpl3Plus;
+    platforms = mlton.meta.platforms;
+    maintainers = with maintainers; [ athas ];
+    mainProgram = "smlfut";
+  };
+}
