From: "Kenny MacDermid" <kenny@macdermid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espanso: add bash to allow Shell Extension matches
Date: Mon, 15 Apr 2024 20:35:17 +0000
Message-ID: <304360.patch.f8fb7d3f34f6@nixpkgs.nixlore.dev>
In-Reply-To: <304360@nixpkgs.nixlore.dev>
References: <304360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304360/commits/f8fb7d3f34f6c4884054d6308ceef45244d67136
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Matches in Espanso can run shell commands. While these commands
work when Espanso is started manually, they fail when Espanso is
run as a service because bash is not included in the PATH. Adding
bash as a dependency allows shell commands to work in services.
---
 pkgs/by-name/es/espanso/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 636bec07ee1e..769f977fa74b 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   pkg-config,
+  bash,
   extra-cmake-modules,
   dbus,
   libX11,
@@ -73,6 +74,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [
+      bash
       wxGTK32
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
@@ -120,7 +122,10 @@ rustPlatform.buildRustPackage rec {
         wrapProgram $out/bin/espanso \
           --prefix PATH : ${
             lib.makeBinPath (
-              lib.optionals stdenv.hostPlatform.isLinux [
+              [
+                bash
+              ]
+              ++ lib.optionals stdenv.hostPlatform.isLinux [
                 libnotify
                 setxkbmap
               ]
