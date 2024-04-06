From: "imrying" <philiprying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dscanner: init at 0.16.0-beta.4
Date: Sat, 06 Apr 2024 19:52:03 +0000
Message-ID: <302165.patch.989382be20ca@nixpkgs.nixlore.dev>
In-Reply-To: <302165@nixpkgs.nixlore.dev>
References: <302165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302165/commits/989382be20caf51d90314ad0a3c7eba854f1842c
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dscanner/package.nix | 35 ++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ds/dscanner/package.nix

diff --git a/pkgs/by-name/ds/dscanner/package.nix b/pkgs/by-name/ds/dscanner/package.nix
new file mode 100644
index 000000000000..b60075632188
--- /dev/null
+++ b/pkgs/by-name/ds/dscanner/package.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchFromGitHub, gnumake, ldc }:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dscanner";
+  version = "0.16.0-beta.4";
+
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "D-Scanner";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5rct/HgQfmY79divQNxriKwSW+7N2poWHnV9NbDyJo8=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ gnumake ldc];
+
+  preBuild = ''
+    mkdir -p bin
+    echo "${finalAttrs.version}" > bin/githash.txt
+    export DC=ldc2
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 bin/dscanner -t $out/bin
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "D-Scanner is a tool for analyzing D source code";
+    homepage = "https://github.com/dlang-community/D-Scanner";
+    license = lib.licenses.boost;
+    mainProgram = "dscanner";
+    maintainers = with lib.maintainers; [ imrying ];
+  };
+})
