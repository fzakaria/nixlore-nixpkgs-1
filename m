From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] libsForQt5.qt5.qtwebengine: replace gcc.arch with cpu model
Date: Wed, 22 May 2024 01:45:11 +0000
Message-ID: <313539.patch.e7c31809ac78@nixpkgs.nixlore.dev>
In-Reply-To: <313539@nixpkgs.nixlore.dev>
References: <313539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313539/commits/e7c31809ac786804a517d1cf12d365255b3ed84c
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 38ad37fc0364..cb79041536c2 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -167,7 +167,7 @@ qtModule ({
         ] ++ lib.optionals stdenv.cc.isGNU [
           # with gcc8, -Wclass-memaccess became part of -Wall and this exceeds the logging limit
           "-Wno-class-memaccess"
-        ] ++ lib.optionals (stdenv.hostPlatform.gcc.arch or "" == "sandybridge") [
+        ] ++ lib.optionals (stdenv.hostPlatform.cpuModel.gnu or "" == "sandybridge") [
           # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
           # TODO: investigate and fix properly
           "-march=westmere"
