From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] swaycwd: use new buildNimPackage
Date: Mon, 20 Nov 2023 10:30:19 +0000
Message-ID: <268685.patch.73a387a45e0f@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/73a387a45e0fcfd91267ae63e80fb8eb6fb08a55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaycwd/package.nix    | 35 ++++++++++++++++++++++++++
 pkgs/tools/wayland/swaycwd/default.nix | 34 -------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 35 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/sw/swaycwd/package.nix
 delete mode 100644 pkgs/tools/wayland/swaycwd/default.nix

diff --git a/pkgs/by-name/sw/swaycwd/package.nix b/pkgs/by-name/sw/swaycwd/package.nix
new file mode 100644
index 000000000000..1a3678c81c85
--- /dev/null
+++ b/pkgs/by-name/sw/swaycwd/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, buildNimPackage
+, fetchFromGitLab
+, enableShells ? [ "bash" "zsh" "fish" "sh" "posh" "codium" ]
+}:
+
+buildNimPackage (finalAttrs: {
+  pname = "swaycwd";
+  version = "0.2.1";
+
+  src = fetchFromGitLab {
+    owner = "cab404";
+    repo = finalAttrs.pname;
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-R/LnojbA0vBQVivGLaoM0+M4qVJ7vjf4kggB59i896w=";
+  };
+
+  preConfigure = ''
+    {
+      echo 'let enabledShells: seq[string] = @${builtins.toJSON enableShells}'
+      echo 'export enabledShells'
+    } > src/shells.nim
+  '';
+
+  nimFlags = [ "--opt:speed" ];
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/cab404/swaycwd";
+    description = "Returns cwd for shell in currently focused sway window, or home directory if cannot find shell";
+    maintainers = with maintainers; [ cab404 ];
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+    mainProgram = "swaycwd";
+  };
+})
diff --git a/pkgs/tools/wayland/swaycwd/default.nix b/pkgs/tools/wayland/swaycwd/default.nix
deleted file mode 100644
index 9ca91675a35f..000000000000
--- a/pkgs/tools/wayland/swaycwd/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, nimPackages
-, fetchFromGitLab
-, enableShells ? [ "bash" "zsh" "fish" "sh" "posh" "codium" ]
-}:
-nimPackages.buildNimPackage rec{
-  pname = "swaycwd";
-  version = "0.2.1";
-
-  src = fetchFromGitLab {
-    owner = "cab404";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-R/LnojbA0vBQVivGLaoM0+M4qVJ7vjf4kggB59i896w=";
-  };
-
-  preConfigure = ''
-    {
-      echo 'let enabledShells: seq[string] = @${builtins.toJSON enableShells}'
-      echo 'export enabledShells'
-    } > src/shells.nim
-  '';
-
-  nimFlags = [ "--opt:speed" ];
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/cab404/swaycwd";
-    description = "Returns cwd for shell in currently focused sway window, or home directory if cannot find shell";
-    maintainers = with maintainers; [ cab404 ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Only;
-    mainProgram = "swaycwd";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 526615388b82..70f805e425d6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4795,8 +4795,6 @@ with pkgs;
 
   swaykbdd = callPackage ../tools/wayland/swaykbdd { };
 
-  swaycwd = callPackage ../tools/wayland/swaycwd { };
-
   swayr = callPackage ../tools/wayland/swayr { };
 
   swayrbar = callPackage ../tools/wayland/swayrbar { };
