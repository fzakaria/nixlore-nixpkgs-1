From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steamtinkerlaunch: add steamcompattool output
Date: Sun, 06 Oct 2024 22:04:55 +0000
Message-ID: <346956.patch.1dc34aa94a16@nixpkgs.nixlore.dev>
In-Reply-To: <346956@nixpkgs.nixlore.dev>
References: <346956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346956/commits/1dc34aa94a169cdbde87396fd5ffadac19c5627d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to integrate this into our steam derivation's
extraCompatPackages
---
 .../tools/games/steamtinkerlaunch/default.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
index bf414fb2b34b..0d7551ca30a2 100644
--- a/pkgs/tools/games/steamtinkerlaunch/default.nix
+++ b/pkgs/tools/games/steamtinkerlaunch/default.nix
@@ -25,8 +25,20 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-CGtSGAm+52t2zFsPJEsm76w+FEHhbOd9NYuerGa31tc=";
   };
 
+  outputs = [ "out" "steamcompattool" ];
+
   installFlags = [ "PREFIX=\${out}" ];
 
+  nativeBuildInputs = let
+    # We need a `steam` command in order to install the compat tool
+    fakeSteam = writeShellApplication {
+      name = "steam";
+      text = "exit 0";
+    };
+  in [
+    fakeSteam
+  ];
+
   postInstall =
     let
       # We (ab)use writeShellApplication to produce a header for a shell script
@@ -52,11 +64,31 @@ stdenvNoCC.mkDerivation {
         text = "";
         bashOptions = [ ];
       };
+      fakeYad = writeShellApplication {
+        name = "yad";
+        text = "echo ${yad.version} FAKE";
+      };
     in
     ''
       cp $out/bin/steamtinkerlaunch $TMPDIR/steamtinkerlaunch
       install ${lib.getExe header} -T $out/bin/steamtinkerlaunch
       tail -n +2 $TMPDIR/steamtinkerlaunch >> $out/bin/steamtinkerlaunch
+
+      # Create a fake steam dir, it checks this and reads a few values
+      steamdir=$TMPDIR/.local/share/Steam/
+      mkdir -p $steamdir/config/
+      echo \"path\" \"$steamdir\" > $steamdir/config/config.vdf
+      mkdir $TMPDIR/.steam/
+      ln -s $steamdir $TMPDIR/.steam/steam
+
+      cp -a $out/bin/steamtinkerlaunch $TMPDIR/steamtinkerlaunch
+      # yad cannot print its version without a graphical session https://github.com/v1cont/yad/issues/277
+      substituteInPlace $TMPDIR/steamtinkerlaunch --replace ${yad} ${fakeYad}
+      HOME=$TMPDIR $TMPDIR/steamtinkerlaunch compat add
+
+      cp -a $steamdir/compatibilitytools.d/SteamTinkerLaunch $steamcompattool
+      # It creates this symlink but it points to $TMPDIR
+      ln -sfn $out/bin/steamtinkerlaunch $steamcompattool/
     '';
 
   meta = with lib; {
