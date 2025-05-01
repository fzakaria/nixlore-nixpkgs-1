From: "Alexander" <blue.coral070@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Thu, 01 May 2025 05:03:08 +0000
Message-ID: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
In-Reply-To: <403214@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214/commits/b791dac98f7736f04307cd9c36abbeaae92ac0b3
X-GitHub-Login: Rodev007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freediameter/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/fr/freediameter/package.nix

diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
new file mode 100644
index 000000000000..594de4833189
--- /dev/null
+++ b/pkgs/by-name/fr/freediameter/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  cmake,
+  flex,
+  pkg-config,
+  gnutls,
+  libgcrypt,
+  libidn2,
+  lksctp-tools,
+  unstableGitUpdater,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "freediameter";
+  version = "1.5.0-unstable-2025-03-16";
+
+  src = fetchFromGitHub {
+    owner = "freeDiameter";
+    repo = "freeDiameter";
+    rev = "8e525acdfd439995f3e8e26d5a802fc4ad95d24c";
+    hash = "sha256-ai2R8scP++tdPh303RAl0qdIpehzFoyykAuAyl2w3MA=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    flex
+    pkg-config
+  ];
+
+  buildInputs = [
+    gnutls
+    libgcrypt
+    libidn2
+    lksctp-tools
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Implementation of the Diameter Protocol";
+    homepage = "https://github.com/freeDiameter/freeDiameter";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+  };
+})
