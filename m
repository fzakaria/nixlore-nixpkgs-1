From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] fider: init at 0.21.1
Date: Wed, 22 May 2024 15:51:58 +0000
Message-ID: <313713.patch.ec4811e2b3de@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/ec4811e2b3dedf9be51fad62af83243a3bdd18c7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fider/package.nix | 59 +++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/fi/fider/package.nix

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
new file mode 100644
index 000000000000..6e357272792b
--- /dev/null
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+  buildGoModule,
+  fetchFromGitHub,
+  buildNpmPackage,
+}:
+
+let
+  version = "0.21.1";
+
+  src = fetchFromGitHub {
+    owner = "getfider";
+    repo = "fider";
+    rev = "v${version}";
+    hash = "sha256-kxOorXlLkBpqWrYqLz0PbWePtdmBnL6tw1eE6g7H6dM=";
+  };
+
+  server = buildGoModule {
+    inherit src version;
+    pname = "fider-server";
+
+    vendorHash = "sha256-cgUBuExQ/RTcfnWlbcCja+kF3f5CLgoQJqqJg+d5ZzA=";
+
+    ldflags = [
+      "-s"
+      "-w"
+    ];
+  };
+
+  frontend = buildNpmPackage {
+    inherit src version;
+    pname = "fider-frontend";
+
+    npmDepsHash = "sha256-YsWRJab/dPiZxBwvE0B3cf/L8CJpdTrOD+bWU4OSX+o=";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fider";
+  inherit version;
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    ls -la ${server} ${frontend}
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Open platform to collect and prioritize feedback";
+    homepage = "https://github.com/getfider/fider";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "fider";
+    maintainers = with lib.maintainers; [ ];
+  };
+})
