From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linalg: init at 2.2
Date: Wed, 16 Apr 2025 19:17:01 +0000
Message-ID: <399290.patch.6c98eb583a81@nixpkgs.nixlore.dev>
In-Reply-To: <399290@nixpkgs.nixlore.dev>
References: <399290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399290/commits/6c98eb583a81130be44e976f929e583a0ce74678
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linalg/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/linalg/package.nix

diff --git a/pkgs/by-name/li/linalg/package.nix b/pkgs/by-name/li/linalg/package.nix
new file mode 100644
index 000000000000..7daf050b5fe0
--- /dev/null
+++ b/pkgs/by-name/li/linalg/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lialg";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "sgorsten";
+    repo = "linalg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2I+sJca0tf/CcuoqaldfwPVRrzNriTXO60oHxsFQSnE=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 linalg.h -t $out/include
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Single-header, public domain, short vector math library for C++";
+    homepage = "https://github.com/sgorsten/linalg";
+    license = lib.licenses.publicDomain;
+    maintainers = [ lib.maintainers.eymeric ];
+    platforms = lib.platforms.all;
+  };
+})
