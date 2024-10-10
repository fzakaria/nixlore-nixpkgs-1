From: "Matthew Kenigsberg" <matthew@floxdev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] granted: fix wrapping of assume script
Date: Thu, 10 Oct 2024 23:32:30 +0000
Message-ID: <347816.patch.2fc61b161dfa@nixpkgs.nixlore.dev>
In-Reply-To: <347816@nixpkgs.nixlore.dev>
References: <347816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347816/commits/2fc61b161dfaddc4455fce44749e391934ce58e1
X-GitHub-Login: mkenigs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a few problems with the assume script in the granted package.

- assume is currently being exec'ed by a wrapper script created with
  wrapProgram, but it should be sourced. This causes the error:
```
line 172: return: can only `return' from a function or sourced script
```

- assume inspects argv[0] to check if an alias has been added to the
  user's shell profile. This means a wrapper of any kind won't work,
  even if it called source instead of exec, because source will still
  set argv[0]. This means assume always tries to add the alias, but it
  fails when it has already added the alias.
```
[i] To assume roles with Granted, we need to add an alias to your shell profile (https://docs.commonfate.io/granted/internals/shell-alias)
? Install zsh alias at /Users/matthew/.zshenv Yes

[✘] the Granted alias has already been added to /Users/matthew/.zshenv
```

- assume depends on assumego, so if it is run directly from e.g. a
  result directory created with `nix build`, it will output
```
line 22: assumego: command not found
```

Fix all of these problems by dropping the wrapper around assume, and
instead insert a few lines into the start of the assume script that add
xdg-utils and granted to assume's PATH.
---
 pkgs/by-name/gr/granted/package.nix | 40 +++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
index 9c9454bf1779..43a32eb4d180 100644
--- a/pkgs/by-name/gr/granted/package.nix
+++ b/pkgs/by-name/gr/granted/package.nix
@@ -38,17 +38,41 @@ buildGoModule rec {
     "cmd/granted"
   ];
 
-  postInstall = ''
-    ln -s $out/bin/granted $out/bin/assumego
+  postInstall =
+    let
+      # assume depends on assumego, so we add (placeholder "out") to its path
+      addToAssumePath = lib.makeBinPath [
+        xdg-utils
+        (placeholder "out")
+      ];
+    in
+    ''
+      ln -s $out/bin/granted $out/bin/assumego
 
-    # Install shell script
-    install -Dm755 $src/scripts/assume $out/bin/assume
-    substituteInPlace $out/bin/assume \
-      --replace /bin/bash ${bash}/bin/bash
+      # Create script with correct permissions
+      install -Dm755 /dev/null $out/bin/assume
 
-    wrapProgram $out/bin/assume \
-      --suffix PATH : ${lib.makeBinPath [ xdg-utils ]}
+      # assume is a script that must be sourced
+      # We can't wrap it because it inspects $0 and calls return, which can only
+      # be done in sourced scripts.
+      # So instead we insert the following snippet into the beginning of the
+      # script to add to PATH.
+      # This is borrowed from wrapProgram --suffix PATH :
+      addToPath="$(cat << 'EOF'
 
+      PATH=''${PATH:+':'$PATH':'}
+      if [[ $PATH != *':'''${addToAssumePath}''':'* ]]; then
+          PATH=$PATH'${addToAssumePath}'
+      fi
+      PATH=''${PATH#':'}
+      PATH=''${PATH%':'}
+      export PATH
+
+      EOF
+      )"
+
+      # Insert below the #!/bin/sh shebang
+      echo "$addToPath" | sed "/#!\/bin\/sh/r /dev/stdin" $src/scripts/assume >> $out/bin/assume
   '' + lib.optionalString withFish ''
     # Install fish script
     install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
