From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] centijson
Date: Fri, 11 Dec 2026 20:00:44 +0000
Message-ID: <600991.patch.16cc20bb04d2@nixpkgs.nixlore.dev>
In-Reply-To: <600991@nixpkgs.nixlore.dev>
References: <600991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600991/commits/16cc20bb04d2041631a9d857f4787a6e5ab82ff3
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ce/centijson/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ce/centijson/package.nix

diff --git a/pkgs/by-name/ce/centijson/package.nix b/pkgs/by-name/ce/centijson/package.nix
new file mode 100644
index 000000000000..a6edcf4701b3
--- /dev/null
+++ b/pkgs/by-name/ce/centijson/package.nix
@@ -0,0 +1,48 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "centijson";
+  version = "0.0.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mity";
+    repo = "centijson";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ruyTE/IzpIlRxIWNRntLDUUHeijmhxL00ShIfKctl4k=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib
+    mkdir -p $out/include
+    cp libjson.a $out/lib/
+    cp $src/src/*.h $out/include
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/mity/centijson";
+    description = "";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixsinger ];
+    platforms = lib.platforms.unix;
+  };
+})
