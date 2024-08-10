From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotter: move to by-name
Date: Sat, 10 Aug 2024 05:19:16 +0000
Message-ID: <333606.patch.82642e11e719@nixpkgs.nixlore.dev>
In-Reply-To: <333606@nixpkgs.nixlore.dev>
References: <333606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333606/commits/82642e11e7198ddd7bd27592189ebccfa93a8ffe
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotter/package.nix | 47 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/dotter/default.nix | 47 ------------------------------
 pkgs/top-level/all-packages.nix    |  4 ---
 3 files changed, 47 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/do/dotter/package.nix
 delete mode 100644 pkgs/tools/misc/dotter/default.nix

diff --git a/pkgs/by-name/do/dotter/package.nix b/pkgs/by-name/do/dotter/package.nix
new file mode 100644
index 000000000000..5aeb7351236c
--- /dev/null
+++ b/pkgs/by-name/do/dotter/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nix-update-script
+, rustPlatform
+, darwin
+, which
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "dotter";
+  version = "0.13.2";
+
+  src = fetchFromGitHub {
+    owner = "SuperCuber";
+    repo = "dotter";
+    rev = "v${version}";
+    hash = "sha256-IV3wvmRiRtzu5UhIlL1BnL8hy+fQHQA9Mfiy6dIsjdw=";
+  };
+
+  cargoHash = "sha256-jNHq1cH3I29b6LIoO2ApLDTYzFGGSua1lACvYCBpbQQ=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
+
+  nativeCheckInputs = [ which installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd dotter \
+      --bash <($out/bin/dotter gen-completions --shell bash) \
+      --fish <($out/bin/dotter gen-completions --shell fish) \
+      --zsh <($out/bin/dotter gen-completions --shell zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+
+  meta = with lib; {
+    description = "Dotfile manager and templater written in rust 🦀";
+    homepage = "https://github.com/SuperCuber/dotter";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [ linsui ];
+    mainProgram = "dotter";
+  };
+}
diff --git a/pkgs/tools/misc/dotter/default.nix b/pkgs/tools/misc/dotter/default.nix
deleted file mode 100644
index 5dc48bfaf020..000000000000
--- a/pkgs/tools/misc/dotter/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, nix-update-script
-, rustPlatform
-, CoreServices
-, which
-, installShellFiles
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "dotter";
-  version = "0.13.2";
-
-  src = fetchFromGitHub {
-    owner = "SuperCuber";
-    repo = "dotter";
-    rev = "v${version}";
-    hash = "sha256-IV3wvmRiRtzu5UhIlL1BnL8hy+fQHQA9Mfiy6dIsjdw=";
-  };
-
-  cargoHash = "sha256-jNHq1cH3I29b6LIoO2ApLDTYzFGGSua1lACvYCBpbQQ=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
-
-  nativeCheckInputs = [ which installShellFiles ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd dotter \
-      --bash <($out/bin/dotter gen-completions --shell bash) \
-      --fish <($out/bin/dotter gen-completions --shell fish) \
-      --zsh <($out/bin/dotter gen-completions --shell zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-
-  meta = with lib; {
-    description = "Dotfile manager and templater written in rust 🦀";
-    homepage = "https://github.com/SuperCuber/dotter";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ linsui ];
-    mainProgram = "dotter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca8ad8b3f630..104577cd5bb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3627,10 +3627,6 @@ with pkgs;
 
   doona = callPackage ../tools/security/doona { };
 
-  dotter = callPackage ../tools/misc/dotter {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   droidcam = callPackage ../applications/video/droidcam { };
 
   droidmote = callPackage ../tools/inputmethods/droidmote { };
