From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] openvpn3: pin to asio_1_32_0
Date: Fri, 06 Jun 2025 09:54:21 +0000
Message-ID: <414478.patch.9f5a65aa12d9@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/9f5a65aa12d9a560a22a932fb825fede6afab54b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvpn3/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index 10560959b300..c4223f7a93d3 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  asio,
+  asio_1_32_0,
   glib,
   jsoncpp,
   libcap_ng,
@@ -81,7 +81,8 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    asio
+    # Depends on io_service
+    asio_1_32_0
     glib
     jsoncpp
     libcap_ng
@@ -101,7 +102,7 @@ stdenv.mkDerivation rec {
     (lib.mesonOption "bash-completion" "enabled")
     (lib.mesonOption "test_programs" "disabled")
     (lib.mesonOption "unit_tests" "disabled")
-    (lib.mesonOption "asio_path" "${asio}")
+    (lib.mesonOption "asio_path" "${asio_1_32_0}")
     (lib.mesonOption "dbus_policy_dir" "${placeholder "out"}/share/dbus-1/system.d")
     (lib.mesonOption "dbus_system_service_dir" "${placeholder "out"}/share/dbus-1/system-services")
     (lib.mesonOption "systemd_system_unit_dir" "${placeholder "out"}/lib/systemd/system")
