From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] patchutils: add man pages
Date: Wed, 29 Nov 2023 13:44:06 +0000
Message-ID: <270939.patch.4dae8d701695@nixpkgs.nixlore.dev>
In-Reply-To: <270939@nixpkgs.nixlore.dev>
References: <270939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270939/commits/4dae8d701695d8a2a8757613626385b9ef1b5b4a
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/patchutils/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index d1cd4334e119..aaf656abe408 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
     inherit sha256;
   };
 
+  outputs = [ "man" "out" ];
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ perl ] ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
@@ -23,6 +25,9 @@ stdenv.mkDerivation rec {
       wrapProgram "$bin" \
         --prefix PATH : "$out/bin"
     done
+
+    mkdir -p $man/share/man/man1
+    cp doc/*.1 $man/share/man/man1
   '';
 
   doCheck = lib.versionAtLeast version "0.3.4";
