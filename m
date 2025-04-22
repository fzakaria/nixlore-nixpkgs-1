From: "Jonathan Poulter" <poulter7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lowfi: mpris feature only on Linux
Date: Tue, 22 Apr 2025 04:40:15 +0000
Message-ID: <400729.patch.01902fc8b9d2@nixpkgs.nixlore.dev>
In-Reply-To: <400729@nixpkgs.nixlore.dev>
References: <400729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400729/commits/01902fc8b9d2aacf5bfc030e6493655cec2ca5cb
X-GitHub-Login: poulter7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lowfi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lowfi/package.nix b/pkgs/by-name/lo/lowfi/package.nix
index 8ff50bc7d6b3..7a03cab4ab15 100644
--- a/pkgs/by-name/lo/lowfi/package.nix
+++ b/pkgs/by-name/lo/lowfi/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-waQcxdVXZZ09wuLWUNL4nRUHF1rIDI8lAfYc/1bxMl0=";
 
-  buildFeatures = [ "mpris" ];
+  buildFeatures = lib.optionals stdenv.hostPlatform.isLinux [ "mpris" ];
 
   nativeBuildInputs = [
     pkg-config
