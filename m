From: "Alexander" <41731334+qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notmuch-bower: add update script
Date: Wed, 19 Feb 2025 01:39:08 +0000
Message-ID: <383226.patch.0f20926fac7b@nixpkgs.nixlore.dev>
In-Reply-To: <383226@nixpkgs.nixlore.dev>
References: <383226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383226/commits/0f20926fac7b426c63cc6c617f44e2703664cf47
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/notmuch-bower/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/no/notmuch-bower/package.nix b/pkgs/by-name/no/notmuch-bower/package.nix
index 1bb1c050171d..40af29e9f7c3 100644
--- a/pkgs/by-name/no/notmuch-bower/package.nix
+++ b/pkgs/by-name/no/notmuch-bower/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
   mercury,
   pandoc,
   ncurses,
@@ -21,10 +22,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-CqA9JU/ujqIn/NvtbPtSWxKDYCv4oDdLCgbf2jj9Av4=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [
     mercury
     pandoc
   ];
+
   postPatch = ''
     substituteInPlace src/compose.m --replace 'shell_quoted("base64' 'shell_quoted("${coreutils}/bin/base64'
     substituteInPlace src/detect_mime_type.m --replace 'shell_quoted("file' 'shell_quoted("${file}/bin/file'
