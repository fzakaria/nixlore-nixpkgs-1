From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] pc-ble-driver: pin to asio_1_32_0
Date: Fri, 06 Jun 2025 09:54:22 +0000
Message-ID: <414478.patch.f23cd25c107a@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/f23cd25c107a69f9213a2ec6fb1a23d6dd5b36be
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pc-ble-driver/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pc-ble-driver/package.nix b/pkgs/by-name/pc/pc-ble-driver/package.nix
index 24b6ae8b58ae..cfa299a04036 100644
--- a/pkgs/by-name/pc/pc-ble-driver/package.nix
+++ b/pkgs/by-name/pc/pc-ble-driver/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   cmake,
   git,
-  asio,
+  asio_1_32_0,
   catch2,
   spdlog,
   udev,
@@ -47,7 +47,8 @@ stdenv.mkDerivation rec {
     git
   ];
   buildInputs = [
-    asio
+    # Depends on io_service
+    asio_1_32_0
     catch2
     spdlog
   ];
