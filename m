From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk-recorder: 5.0.1 -> 5.0.2
Date: Sat, 26 Apr 2025 14:12:40 +0000
Message-ID: <402042.patch.f225089b9f45@nixpkgs.nixlore.dev>
In-Reply-To: <402042@nixpkgs.nixlore.dev>
References: <402042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402042/commits/f225089b9f45a15826c8c334da72e23637e4d11b
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trunk-recorder/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
index f7846b0ac194..c79b8c590a5f 100644
--- a/pkgs/by-name/tr/trunk-recorder/package.nix
+++ b/pkgs/by-name/tr/trunk-recorder/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "trunk-recorder";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "robotastic";
     repo = "trunk-recorder";
     rev = "v${version}";
-    hash = "sha256-d2iBCSLR3kr6rnLXO3MeGVdi6+8pqXZqW/yhxAvA1cY=";
+    hash = "sha256-UTowlW2xKJllYlEvfEVQEyjNmFX3oafKJThIYDx7dkc=";
   };
 
   cmakeFlags = [ "-DCMAKE_SKIP_BUILD_RPATH=ON" ];
@@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
     ++ lib.optionals hackrfSupport [ hackrf ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ mpir ];
 
+  postPatch = ''
+    # fix broken symlink
+    rm -v trunk-recorder/git.h
+    cp -v git.h trunk-recorder/git.h
+  '';
+
   postFixup = ''
     wrapProgram $out/bin/trunk-recorder --prefix PATH : ${
       lib.makeBinPath [
