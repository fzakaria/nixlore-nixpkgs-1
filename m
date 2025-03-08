From: "Liam Murphy" <liampm32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bender: init at 0.28.1
Date: Sat, 08 Mar 2025 08:11:30 +0000
Message-ID: <388149.patch.edbce77c4558@nixpkgs.nixlore.dev>
In-Reply-To: <388149@nixpkgs.nixlore.dev>
References: <388149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388149/commits/edbce77c45580d1f11eb44d908c0775978bb4fde
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bender/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/be/bender/package.nix

diff --git a/pkgs/by-name/be/bender/package.nix b/pkgs/by-name/be/bender/package.nix
new file mode 100644
index 000000000000..62465ffbe764
--- /dev/null
+++ b/pkgs/by-name/be/bender/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+}:
+let
+  target = stdenv.hostPlatform.rust.cargoShortTarget;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bender";
+  version = "0.28.1";
+
+  src = fetchFromGitHub {
+    owner = "pulp-platform";
+    repo = "bender";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eC4BY3ri73vgEtcXoPQ5NDknjZcPrKOzLo2vXWj4Adg=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-fV4pWSRNlXCdnpeDgg3QW8s1Ixd1LEY8qP/Pb4t5xdc=";
+
+  nativeCheckInputs = [ gitMinimal ];
+  postCheck = ''
+    patchShebangs --build tests
+    BENDER="target/${target}/$cargoBuildType/bender" tests/run_all.sh
+  '';
+
+  meta = {
+    description = "Dependency management tool for hardware projects";
+    homepage = "https://github.com/pulp-platform/bender";
+    changelog = "https://github.com/pulp-platform/bender/releases/tag/${finalAttrs.src.rev}";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ Liamolucko ];
+    mainProgram = "bender";
+    platforms = lib.platforms.all;
+  };
+})
