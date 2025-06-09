From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miunlocktool: init at 1.5.9
Date: Mon, 09 Jun 2025 07:34:39 +0000
Message-ID: <411647.c2954943455@nixpkgs.nixlore.dev>
In-Reply-To: <411647@nixpkgs.nixlore.dev>
References: <411647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411647#issuecomment-2954943455
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my preferred solution to this issue of copying main executable, fyi:
```patch
diff --git a/pkgs/by-name/mi/miunlocktool/package.nix b/pkgs/by-name/mi/miunlocktool/package.nix
index 09629337a8fe..7c6e1b7ab4c5 100644
--- a/pkgs/by-name/mi/miunlocktool/package.nix
+++ b/pkgs/by-name/mi/miunlocktool/package.nix
@@ -17,21 +17,23 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-uXYWYzn5zwzX6yXQjQWV95t9YmEnZqxPRPYoy8M+7Fk=";
   };
 
+  postPatch = ''
+    cat <<EOF >> pyproject.toml
+    [project.scripts]
+    miunlocktool = "MiUnlockTool:main"
+    EOF
+  '';
+
   nativeBuildInputs = with python3Packages; [ setuptools ];
-  dependencies =
-    [ android-tools ]
-    ++ (with python3Packages; [
-      requests
-      colorama
-      pycryptodomex
-    ]);
 
-  installPhase = ''
-    install -Dm0755 MiUnlockTool.py $out/bin/miunlocktool
-    patchShebangs $out/bin/miunlocktool
+  dependencies = with python3Packages; [
+    requests
+    colorama
+    pycryptodomex
+  ];
 
-    wrapProgram $out/bin/miunlocktool \
-      --prefix PATH : ${lib.makeBinPath [ android-tools ]}
+  preFixup = ''
+    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ android-tools ]})
   '';
 
   meta = {
```
It would be good if you can submit that two lines to upstream pyproject.toml, and make it a patch.
