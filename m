From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] radicle-upstream: fix build; unmark broken
Date: Mon, 22 Apr 2024 04:58:28 +0000
Message-ID: <305910.patch.edbb5916dbdb@nixpkgs.nixlore.dev>
In-Reply-To: <305910@nixpkgs.nixlore.dev>
References: <305910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305910/commits/edbb5916dbdb27b3b72e632cb7b8655efe1ab5a5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radicle-upstream/default.nix                   | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/radicle-upstream/default.nix b/pkgs/applications/version-management/radicle-upstream/default.nix
index ff12f008f4b2..7ff9b3b8cdb4 100644
--- a/pkgs/applications/version-management/radicle-upstream/default.nix
+++ b/pkgs/applications/version-management/radicle-upstream/default.nix
@@ -27,8 +27,11 @@ let
     buildInputs = [ libgcc zlib ];
 
     installPhase = ''
-      mkdir -p $out/bin/
-      install -Dm755 ${contents}/resources/git-remote-rad $out/bin/git-remote-rad
+      runHook preInstall
+
+      install -Dm555 resources/git-remote-rad -t $out/bin
+
+      runHook postInstall
     '';
   };
 
@@ -46,7 +49,7 @@ let
       # desktop item
       install -m 444 -D ${contents}/${pname}.desktop $out/share/applications/${pname}.desktop
       substituteInPlace $out/share/applications/${pname}.desktop \
-        --replace 'Exec=AppRun' 'Exec=${pname}'
+        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
 
       # icon
       install -m 444 -D ${contents}/${pname}.png \
@@ -62,8 +65,12 @@ let
     sourceRoot = ".";
 
     installPhase = ''
+      runHook preInstall
+
       mkdir -p $out/Applications
       cp -r *.app $out/Applications
+
+      runHook postInstall
     '';
   };
 
@@ -74,7 +81,6 @@ let
     maintainers = with maintainers; [ d-xo ];
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    broken = stdenv.isLinux; # last successful build 2023-04-11
   };
 in
 if stdenv.isDarwin
