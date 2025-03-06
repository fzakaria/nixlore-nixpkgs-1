From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] qir-runner: fix aarxh64-linux build
Date: Thu, 06 Mar 2025 21:30:50 +0000
Message-ID: <387733.patch.8e8eceff3038@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733/commits/8e8eceff30381f5b06217e474c84ef50c6e51622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qi/qir-runner/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/qi/qir-runner/package.nix b/pkgs/by-name/qi/qir-runner/package.nix
index 2d1270274f63..8bca49d71560 100644
--- a/pkgs/by-name/qi/qir-runner/package.nix
+++ b/pkgs/by-name/qi/qir-runner/package.nix
@@ -20,6 +20,11 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-65ioZ+7Xo4ocpFFVvwtY6Hn1FKuI48hcAfbAjPnSYEs=";
   };
 
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   nativeBuildInputs = [ llvmPackages_19.llvm ];
   buildInputs = [
     libffi
