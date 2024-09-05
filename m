From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] musescore: fix Darwin build
Date: Thu, 05 Sep 2024 20:11:36 +0000
Message-ID: <339895.patch.e078384da51a@nixpkgs.nixlore.dev>
In-Reply-To: <339895@nixpkgs.nixlore.dev>
References: <339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339895/commits/e078384da51ae22a52d65f55759a8db4f0c3baaa
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index c5a17ba57061..fbfc50a1a684 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -126,6 +126,8 @@ in stdenv'.mkDerivation (finalAttrs: {
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
     qtwayland
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk_11_0.frameworks.Cocoa
   ];
 
   postInstall = ''
