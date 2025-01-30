From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jacktrip: 2.4.1 -> 2.5.1
Date: Thu, 30 Jan 2025 07:54:17 +0000
Message-ID: <377913.patch.f94db112a4e0@nixpkgs.nixlore.dev>
In-Reply-To: <377913@nixpkgs.nixlore.dev>
References: <377913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377913/commits/f94db112a4e0734438cfba23d07173855ff7ccb5
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jacktrip/package.nix | 37 ++++++++++++++++++++--------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ja/jacktrip/package.nix b/pkgs/by-name/ja/jacktrip/package.nix
index c8c98e6fbae1..d03b5e8863c2 100644
--- a/pkgs/by-name/ja/jacktrip/package.nix
+++ b/pkgs/by-name/ja/jacktrip/package.nix
@@ -11,18 +11,20 @@
   python3,
   rtaudio,
   ninja,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
-  version = "2.4.1";
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.5.1";
   pname = "jacktrip";
 
   src = fetchFromGitHub {
     owner = "jacktrip";
     repo = "jacktrip";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-KxpoY7g5oKN2j8rOcFcJf/29xTELxhBn5KBvKB5kL8M=";
+    hash = "sha256-WXUqMKCfZ/ZQLKpfye5cwju4IynitcBPEJwlQ2/+aoo=";
   };
 
   preConfigure = ''
@@ -54,18 +56,33 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  # Can't link to libsamplerate
+  # https://github.com/jacktrip/jacktrip/issues/1380
+  mesonFlags = [ "-Dlibsamplerate=disabled" ];
+
   qmakeFlags = [ "jacktrip.pro" ];
 
-  meta = with lib; {
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     description = "Multi-machine audio network performance over the Internet";
-    mainProgram = "jacktrip";
     homepage = "https://jacktrip.github.io/jacktrip/";
-    license = with licenses; [
+    changelog = "https://github.com/jacktrip/jacktrip/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
       gpl3
       lgpl3
       mit
     ];
-    maintainers = [ maintainers.iwanb ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ iwanb ];
+    platforms = lib.platforms.linux;
+    mainProgram = "jacktrip";
   };
-}
+})
