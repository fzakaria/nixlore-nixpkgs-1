From: "Sinjin23000" <sinjin.rushton03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nnd: init at 0.19 Co-authored-by: Tom van Dijk <18gatenmaker6@gmail.com>
Date: Sat, 10 May 2025 07:03:28 +0000
Message-ID: <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
In-Reply-To: <405806@nixpkgs.nixlore.dev>
References: <405806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405806/commits/e3352ec0b8ba3f14e345810796c668527e05fa0e
X-GitHub-Login: Sinjin2300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nn/nnd/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/nn/nnd/package.nix

diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
new file mode 100644
index 000000000000..d0cb7818c71c
--- /dev/null
+++ b/pkgs/by-name/nn/nnd/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  pkgsCross,
+}:
+let
+  inherit (pkgsCross.musl64) rustPlatform;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nnd";
+  version = "0.19";
+
+  src = fetchFromGitHub {
+    owner = "al13n321";
+    repo = "nnd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DjJDNsyOrDLaMruGLP3arfrCs/7hW24wfjvPncndY+Q=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-Iwipxy0xKDyFLMmdB2FQve6DULX+46Pi9rOaK0bDTB0=";
+
+  meta = {
+    description = "Debugger for Linux";
+    homepage = "https://github.com/al13n321/nnd/tree/main";
+    license = lib.licenses.asl20;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ sinjin2300 ];
+    mainProgram = "nnd";
+  };
+})
