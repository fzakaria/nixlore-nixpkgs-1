From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] quake3: rename the darwin wrapper for consistency
Date: Fri, 07 Mar 2025 20:30:55 +0000
Message-ID: <388021.patch.2e74aafeb6b9@nixpkgs.nixlore.dev>
In-Reply-To: <388021@nixpkgs.nixlore.dev>
References: <388021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388021/commits/2e74aafeb6b9682877c218d6eed52c0c26c21131
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/quake3/wrapper/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/quake3/wrapper/default.nix b/pkgs/games/quake3/wrapper/default.nix
index ba76050f97fd..7c9ed86f9f31 100644
--- a/pkgs/games/quake3/wrapper/default.nix
+++ b/pkgs/games/quake3/wrapper/default.nix
@@ -55,14 +55,12 @@ stdenv.mkDerivation {
       makeWrapper ${env}/bin/ioq3ded $out/bin/${pname}-server \
         --add-flags "${setBasepath}"
 
-      # Renaming application packages on darwin is not quite as simple as they internally
-      # refer to the old name in many places. So we shelve that for now.
-      cp -RL ${env}/Applications/ioquake3.app $out/Applications/
+      cp -RL ${env}/Applications/ioquake3.app/ $out/Applications/${pname}.app
       chmod -R +w $out/Applications/
 
-      wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioquake3 \
+      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioquake3 \
         --add-flags "${setBasepath}"
-      wrapProgram $out/Applications/ioquake3.app/Contents/MacOS/ioq3ded \
+      wrapProgram $out/Applications/${pname}.app/Contents/MacOS/ioq3ded \
         --add-flags "${setBasepath}"
     '';
 
