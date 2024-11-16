From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qt5.qtlocation: fix build with clang 18
Date: Sat, 16 Nov 2024 04:41:26 +0000
Message-ID: <356358.patch.c2ba3317c276@nixpkgs.nixlore.dev>
In-Reply-To: <356358@nixpkgs.nixlore.dev>
References: <356358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356358/commits/c2ba3317c27630ca742ee9d0309d006fc474f21d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/modules/qtlocation.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/modules/qtlocation.nix b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
index 35627af0c685..617a735baaa3 100644
--- a/pkgs/development/libraries/qt-5/modules/qtlocation.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtlocation.nix
@@ -4,6 +4,11 @@ qtModule {
   pname = "qtlocation";
   propagatedBuildInputs = [ qtbase qtmultimedia ];
   outputs = [ "bin" "out" "dev" ];
+  # Clang 18 treats a non-const, narrowing conversion in an initializer list as an error,
+  # which results in a failure building a 3rd party dependency of qtlocation. Just suppress it.
+  env = lib.optionalAttrs (stdenv.cc.isClang && (lib.versionAtLeast (lib.getVersion stdenv.cc) "18")) {
+    NIX_CFLAGS_COMPILE = "-Wno-c++11-narrowing-const-reference";
+  };
   qmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
      # boost uses std::auto_ptr which has been disabled in clang with libcxx
      # This flag re-enables this feature
