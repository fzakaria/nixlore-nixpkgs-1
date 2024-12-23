From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qucsator-rf: enable on darwin
Date: Mon, 23 Dec 2024 03:39:51 +0000
Message-ID: <367543.patch.256577c3605c@nixpkgs.nixlore.dev>
In-Reply-To: <367543@nixpkgs.nixlore.dev>
References: <367543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367543/commits/256577c3605c4e7e46af3c8f62b333b0038298ce
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qucsator-rf/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/qucsator-rf/package.nix b/pkgs/by-name/qu/qucsator-rf/package.nix
index 3667d84b280f..f3ef6f64d18a 100644
--- a/pkgs/by-name/qu/qucsator-rf/package.nix
+++ b/pkgs/by-name/qu/qucsator-rf/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-IvB4CTvK6x4wwUXMoXIqBku1Hh9em6ITTpwFllYsTEg=";
   };
 
+  # Upstream forces NO_DEFAULT_PATH on APPLE
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"/usr/local/opt/bison/bin/"' '"${bison}/bin"'
+  '';
+
   nativeBuildInputs = [
     cmake
     flex
@@ -43,6 +49,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     mainProgram = "qucsator_rf";
     maintainers = with lib.maintainers; [ thomaslepoix ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
