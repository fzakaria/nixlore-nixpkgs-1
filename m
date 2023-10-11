From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bat: migrate to by-name
Date: Wed, 11 Oct 2023 23:59:28 +0000
Message-ID: <260560.patch.ec5b43883a11@nixpkgs.nixlore.dev>
In-Reply-To: <260560@nixpkgs.nixlore.dev>
References: <260560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260560/commits/ec5b43883a118aec791a273d739048eaf8b88a2a
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bat/package.nix | 64 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/bat/default.nix | 64 ---------------------------------
 pkgs/top-level/all-packages.nix |  4 ---
 3 files changed, 64 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/ba/bat/package.nix
 delete mode 100644 pkgs/tools/misc/bat/default.nix

diff --git a/pkgs/by-name/ba/bat/package.nix b/pkgs/by-name/ba/bat/package.nix
new file mode 100644
index 000000000000..53653f3ecd0f
--- /dev/null
+++ b/pkgs/by-name/ba/bat/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenv
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, less
+, libiconv
+, installShellFiles
+, makeWrapper
+, darwin
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bat";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "sharkdp";
+    repo = "bat";
+    rev = "v${version}";
+    hash = "sha256-cGHxB3Wp8yEcJBMtSOec6l7iBsMLhUtJ7nh5fijnWZs=";
+  };
+  cargoHash = "sha256-wZNdYGCLKD80gV1QUTgKsFSNYkbDubknPB3e6dsyEgs=";
+
+  nativeBuildInputs = [ pkg-config installShellFiles makeWrapper ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
+
+  postInstall = ''
+    installManPage $releaseDir/build/bat-*/out/assets/manual/bat.1
+    installShellCompletion $releaseDir/build/bat-*/out/assets/completions/bat.{bash,fish,zsh}
+  '';
+
+  # Insert Nix-built `less` into PATH because the system-provided one may be too old to behave as
+  # expected with certain flag combinations.
+  postFixup = ''
+    wrapProgram "$out/bin/bat" \
+      --prefix PATH : "${lib.makeBinPath [ less ]}"
+  '';
+
+  checkFlags = [ "--skip=pager_more" "--skip=pager_most" ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    testFile=$(mktemp /tmp/bat-test.XXXX)
+    echo -ne 'Foobar\n\n\n42' > $testFile
+    $out/bin/bat -p $testFile | grep "Foobar"
+    $out/bin/bat -p $testFile -r 4:4 | grep 42
+    rm $testFile
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "A cat(1) clone with syntax highlighting and Git integration";
+    homepage = "https://github.com/sharkdp/bat";
+    changelog = "https://github.com/sharkdp/bat/raw/v${version}/CHANGELOG.md";
+    license = with licenses; [ asl20 /* or */ mit ];
+    mainProgram = "bat";
+    maintainers = with maintainers; [ dywedir lilyball zowoq SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
deleted file mode 100644
index 400aec1cd7f4..000000000000
--- a/pkgs/tools/misc/bat/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, less
-, Security
-, libiconv
-, installShellFiles
-, makeWrapper
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "bat";
-  version = "0.23.0";
-
-  src = fetchFromGitHub {
-    owner = "sharkdp";
-    repo = "bat";
-    rev = "v${version}";
-    hash = "sha256-cGHxB3Wp8yEcJBMtSOec6l7iBsMLhUtJ7nh5fijnWZs=";
-  };
-  cargoHash = "sha256-wZNdYGCLKD80gV1QUTgKsFSNYkbDubknPB3e6dsyEgs=";
-
-  nativeBuildInputs = [ pkg-config installShellFiles makeWrapper ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [ Security libiconv ];
-
-  postInstall = ''
-    installManPage $releaseDir/build/bat-*/out/assets/manual/bat.1
-    installShellCompletion $releaseDir/build/bat-*/out/assets/completions/bat.{bash,fish,zsh}
-  '';
-
-  # Insert Nix-built `less` into PATH because the system-provided one may be too old to behave as
-  # expected with certain flag combinations.
-  postFixup = ''
-    wrapProgram "$out/bin/bat" \
-      --prefix PATH : "${lib.makeBinPath [ less ]}"
-  '';
-
-  checkFlags = [ "--skip=pager_more" "--skip=pager_most" ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    testFile=$(mktemp /tmp/bat-test.XXXX)
-    echo -ne 'Foobar\n\n\n42' > $testFile
-    $out/bin/bat -p $testFile | grep "Foobar"
-    $out/bin/bat -p $testFile -r 4:4 | grep 42
-    rm $testFile
-
-    runHook postInstallCheck
-  '';
-
-  meta = with lib; {
-    description = "A cat(1) clone with syntax highlighting and Git integration";
-    homepage = "https://github.com/sharkdp/bat";
-    changelog = "https://github.com/sharkdp/bat/raw/v${version}/CHANGELOG.md";
-    license = with licenses; [ asl20 /* or */ mit ];
-    mainProgram = "bat";
-    maintainers = with maintainers; [ dywedir lilyball zowoq SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93bd824f09fb..1f2a3653ea89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4293,10 +4293,6 @@ with pkgs;
 
   bashmount = callPackage ../tools/filesystems/bashmount { };
 
-  bat = callPackage ../tools/misc/bat {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   bat-extras = recurseIntoAttrs (callPackages ../tools/misc/bat-extras { });
 
   beats = callPackage ../tools/misc/beats { };
