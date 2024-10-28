From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] enchant: compile with Voikko support
Date: Mon, 28 Oct 2024 17:06:22 +0000
Message-ID: <351937.patch.718eb8ff9548@nixpkgs.nixlore.dev>
In-Reply-To: <351937@nixpkgs.nixlore.dev>
References: <351937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351937/commits/718eb8ff9548b7ff0de55759d9b6c72e63e59282
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add (optional) support for the Voikko Finnish language processing library.
---
 pkgs/development/libraries/enchant/2.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
index dbd7cefacb67..77d29fca7a8e 100644
--- a/pkgs/development/libraries/enchant/2.x.nix
+++ b/pkgs/development/libraries/enchant/2.x.nix
@@ -8,12 +8,14 @@
 , hunspell
 , hspell
 , nuspell
+, libvoikko
 , unittest-cpp
 
 , withHspell ? true
 , withAspell ? true
 , withHunspell ? true
 , withNuspell ? true
+, withVoikko ? true
 , withAppleSpell ? stdenv.hostPlatform.isDarwin
 
 , Cocoa
@@ -45,6 +47,8 @@ stdenv.mkDerivation rec {
     hunspell
   ] ++ lib.optionals withNuspell [
     nuspell
+  ] ++ lib.optionals withVoikko [
+    libvoikko
   ] ++ lib.optionals withAppleSpell [
     Cocoa
   ];
@@ -70,6 +74,7 @@ stdenv.mkDerivation rec {
     (lib.withFeature withHspell "hspell")
     (lib.withFeature withHunspell "hunspell")
     (lib.withFeature withNuspell "nuspell")
+    (lib.withFeature withVoikko "voikko")
     (lib.withFeature withAppleSpell "applespell")
   ];
 
