From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] also-core-ucm: replace hardcoded paths to `/bin/rm` and `/bin/mkdir`
Date: Sun, 05 Jan 2025 11:22:47 +0000
Message-ID: <371100.patch.b886c712ebbd@nixpkgs.nixlore.dev>
In-Reply-To: <371100@nixpkgs.nixlore.dev>
References: <371100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371100/commits/b886c712ebbda550501ab45c02bbb3c6ec65bc81
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-ucm-conf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 462f9d3eea16..9e06320e6a4b 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   lib,
   stdenv,
+  coreutils,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,6 +20,10 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
+    substituteInPlace ucm2/lib/card-init.conf \
+      --replace-fail "/bin/rm" "${coreutils}/bin/rm" \
+      --replace-fail "/bin/mkdir" "${coreutils}/bin/mkdir"
+
     mkdir -p $out/share/alsa
     cp -r ucm ucm2 $out/share/alsa
 
