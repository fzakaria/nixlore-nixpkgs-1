From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesa: fix intel-clc not taking disabled
Date: Sat, 25 May 2024 02:58:14 +0000
Message-ID: <314461.patch.b0c740ac45fe@nixpkgs.nixlore.dev>
In-Reply-To: <314461@nixpkgs.nixlore.dev>
References: <314461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314461/commits/b0c740ac45fe8d85574b6ced466107d3db049bd9
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 79c9c0cdf18b..76c35fb5e7f6 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -244,8 +244,11 @@ self = stdenv.mkDerivation {
 
     # Enable RT for Intel hardware
     # https://gitlab.freedesktop.org/mesa/mesa/-/issues/9080
+  ] ++ (if lib.versionAtLeast version "24.1.0" then [
+    (lib.mesonOption "intel-clc" (if stdenv.buildPlatform == stdenv.hostPlatform then "enabled" else "system"))
+  ] else [
     (lib.mesonEnable "intel-clc" (stdenv.buildPlatform == stdenv.hostPlatform))
-  ] ++ lib.optionals stdenv.isDarwin [
+  ]) ++ lib.optionals stdenv.isDarwin [
     # Disable features that are explicitly unsupported on the platform
     (lib.mesonEnable "gbm" false)
     (lib.mesonEnable "xlib-lease" false)
