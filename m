From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] wallust: move to by-name
Date: Tue, 15 Oct 2024 09:46:50 +0000
Message-ID: <348746.patch.868a874c24ab@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/868a874c24ab0e57ca7b1e8ca4054f4f5e8ea376
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wallust/default.nix | 51 ----------------------
 pkgs/by-name/wa/wallust/package.nix        | 51 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/applications/misc/wallust/default.nix
 create mode 100644 pkgs/by-name/wa/wallust/package.nix

diff --git a/pkgs/applications/misc/wallust/default.nix b/pkgs/applications/misc/wallust/default.nix
deleted file mode 100644
index e7db47b118ed..000000000000
--- a/pkgs/applications/misc/wallust/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, fetchFromGitea
-, rustPlatform
-, nix-update-script
-, imagemagick
-, makeWrapper
-, installShellFiles
-}:
-let
-  version = "3.0.0";
-in
-rustPlatform.buildRustPackage {
-  pname = "wallust";
-  inherit version;
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "explosion-mental";
-    repo = "wallust";
-    rev = version;
-    hash = "sha256-vZTHlonepK1cyxHhGu3bVBuOmExPtRFrAnYp71Jfs8c=";
-  };
-
-  cargoHash = "sha256-o6VRekazqbKTef6SLjHqs9/z/Q70auvunP+yFDkclpg=";
-
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
-
-  postInstall = ''
-    installManPage man/wallust*
-    installShellCompletion --cmd wallust \
-      --bash completions/wallust.bash \
-      --zsh completions/_wallust \
-      --fish completions/wallust.fish
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/wallust \
-      --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Better pywal";
-    homepage = "https://codeberg.org/explosion-mental/wallust";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ onemoresuza iynaix ];
-    downloadPage = "https://codeberg.org/explosion-mental/wallust/releases/tag/${version}";
-    mainProgram = "wallust";
-  };
-}
diff --git a/pkgs/by-name/wa/wallust/package.nix b/pkgs/by-name/wa/wallust/package.nix
new file mode 100644
index 000000000000..e7db47b118ed
--- /dev/null
+++ b/pkgs/by-name/wa/wallust/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, fetchFromGitea
+, rustPlatform
+, nix-update-script
+, imagemagick
+, makeWrapper
+, installShellFiles
+}:
+let
+  version = "3.0.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "wallust";
+  inherit version;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "explosion-mental";
+    repo = "wallust";
+    rev = version;
+    hash = "sha256-vZTHlonepK1cyxHhGu3bVBuOmExPtRFrAnYp71Jfs8c=";
+  };
+
+  cargoHash = "sha256-o6VRekazqbKTef6SLjHqs9/z/Q70auvunP+yFDkclpg=";
+
+  nativeBuildInputs = [ makeWrapper installShellFiles ];
+
+  postInstall = ''
+    installManPage man/wallust*
+    installShellCompletion --cmd wallust \
+      --bash completions/wallust.bash \
+      --zsh completions/_wallust \
+      --fish completions/wallust.fish
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/wallust \
+      --prefix PATH : "${lib.makeBinPath [ imagemagick ]}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Better pywal";
+    homepage = "https://codeberg.org/explosion-mental/wallust";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onemoresuza iynaix ];
+    downloadPage = "https://codeberg.org/explosion-mental/wallust/releases/tag/${version}";
+    mainProgram = "wallust";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ddceb3983bc..d144d0b4e951 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33856,8 +33856,6 @@ with pkgs;
 
   yuview = libsForQt5.yuview;
 
-  wallust = callPackage ../applications/misc/wallust { };
-
   zam-plugins = callPackage ../applications/audio/zam-plugins { };
 
   zammad = callPackage ../applications/networking/misc/zammad { };
