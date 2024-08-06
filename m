From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wallust: move to pkgs/by-name
Date: Tue, 06 Aug 2024 05:43:50 +0000
Message-ID: <332638.patch.4a4605c2831d@nixpkgs.nixlore.dev>
In-Reply-To: <332638@nixpkgs.nixlore.dev>
References: <332638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332638/commits/4a4605c2831d0eb09626e59c0bdb15d971f8d1d5
X-GitHub-Login: JohnRTitor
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
index 01d14f72168f..000000000000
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
-  version = "3.0.0-beta";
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
-    hash = "sha256-gGyxRdv2I/3TQWrTbUjlJGsaRv4SaNE+4Zo9LMWmxk8";
-  };
-
-  cargoHash = "sha256-dkHS8EOzmn5VLiKP3SMT0ZGAsk2wzvQeioG7NuGGUzA=";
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
index 000000000000..01d14f72168f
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
+  version = "3.0.0-beta";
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
+    hash = "sha256-gGyxRdv2I/3TQWrTbUjlJGsaRv4SaNE+4Zo9LMWmxk8";
+  };
+
+  cargoHash = "sha256-dkHS8EOzmn5VLiKP3SMT0ZGAsk2wzvQeioG7NuGGUzA=";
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
index d029fbbc1f6b..9fbf163b6ae8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35044,8 +35044,6 @@ with pkgs;
 
   yuview = libsForQt5.yuview;
 
-  wallust = callPackage ../applications/misc/wallust { };
-
   zam-plugins = callPackage ../applications/audio/zam-plugins { };
 
   zammad = callPackage ../applications/networking/misc/zammad { };
