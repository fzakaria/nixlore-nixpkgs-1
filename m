From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] httm: reformat, move to by-name
Date: Sun, 21 Jul 2024 10:39:15 +0000
Message-ID: <328882.patch.c31bf9252952@nixpkgs.nixlore.dev>
In-Reply-To: <328882@nixpkgs.nixlore.dev>
References: <328882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328882/commits/c31bf925295243609e3ac6aa6d3ce43bebcd0760
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httm/package.nix        | 49 +++++++++++++++++++++++++
 pkgs/tools/filesystems/httm/default.nix | 48 ------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ht/httm/package.nix
 delete mode 100644 pkgs/tools/filesystems/httm/default.nix

diff --git a/pkgs/by-name/ht/httm/package.nix b/pkgs/by-name/ht/httm/package.nix
new file mode 100644
index 000000000000..d008e766fef4
--- /dev/null
+++ b/pkgs/by-name/ht/httm/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "httm";
+  version = "0.40.1";
+
+  src = fetchFromGitHub {
+    owner = "kimono-koans";
+    repo = pname;
+    rev = version;
+    hash = "sha256-iJs151HdwcSNlgbbSX/CKBOeGvfEJes8Q8nm/HDfssg=";
+  };
+
+  cargoHash = "sha256-n/UKM+/rXuf4vbc+1TGUTZzmRyYjLNMttmYnUs7HZPw=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postPatch = ''
+    chmod +x scripts/*.bash
+    patchShebangs scripts/*.bash
+  '';
+
+  postInstall = ''
+    installManPage httm.1
+
+    installShellCompletion --cmd httm \
+      --zsh scripts/httm-key-bindings.zsh
+
+    for script in scripts/*.bash; do
+      install -Dm755 "$script" "$out/bin/$(basename "$script" .bash)"
+    done
+
+    install -Dm644 README.md $out/share/doc/README.md
+  '';
+
+  meta = with lib; {
+    description = "Interactive, file-level Time Machine-like tool for ZFS/btrfs";
+    homepage = "https://github.com/kimono-koans/httm";
+    changelog = "https://github.com/kimono-koans/httm/releases/tag/${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ wyndon ];
+    mainProgram = "httm";
+  };
+}
diff --git a/pkgs/tools/filesystems/httm/default.nix b/pkgs/tools/filesystems/httm/default.nix
deleted file mode 100644
index e48bd316ea1d..000000000000
--- a/pkgs/tools/filesystems/httm/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "httm";
-  version = "0.40.1";
-
-  src = fetchFromGitHub {
-    owner = "kimono-koans";
-    repo = pname;
-    rev = version;
-    hash = "sha256-iJs151HdwcSNlgbbSX/CKBOeGvfEJes8Q8nm/HDfssg=";
-  };
-
-  cargoHash = "sha256-n/UKM+/rXuf4vbc+1TGUTZzmRyYjLNMttmYnUs7HZPw=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postPatch = ''
-    chmod +x scripts/*.bash
-    patchShebangs scripts/*.bash
-  '';
-
-  postInstall = ''
-    installManPage httm.1
-
-    installShellCompletion --cmd httm \
-      --zsh scripts/httm-key-bindings.zsh
-
-    for script in scripts/*.bash; do
-      install -Dm755 "$script" "$out/bin/$(basename "$script" .bash)"
-    done
-
-    install -Dm644 README.md $out/share/doc/README.md
-  '';
-
-  meta = with lib; {
-    description = "Interactive, file-level Time Machine-like tool for ZFS/btrfs";
-    homepage = "https://github.com/kimono-koans/httm";
-    changelog = "https://github.com/kimono-koans/httm/releases/tag/${version}";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ wyndon ];
-    mainProgram = "httm";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a079b2f4aee..5b8854090f31 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1851,8 +1851,6 @@ with pkgs;
 
   hsd = callPackage ../tools/misc/hsd { };
 
-  httm = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/httm { };
-
   hyperpotamus = callPackage ../tools/misc/hyperpotamus { };
 
   immich-cli = callPackage ../tools/misc/immich-cli { };
