From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twm: 0.10.2 -> 0.11.0, move to pkgs/by-name
Date: Sat, 28 Sep 2024 18:49:53 +0000
Message-ID: <345159.patch.f6c3b3e8c941@nixpkgs.nixlore.dev>
In-Reply-To: <345159@nixpkgs.nixlore.dev>
References: <345159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345159/commits/f6c3b3e8c94114801864f337c43cf94d45c4ad11
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twm/package.nix | 48 +++++++++++++++++++++++++++++++++
 pkgs/tools/misc/twm/default.nix | 48 ---------------------------------
 pkgs/top-level/all-packages.nix |  4 ---
 3 files changed, 48 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/tw/twm/package.nix
 delete mode 100644 pkgs/tools/misc/twm/default.nix

diff --git a/pkgs/by-name/tw/twm/package.nix b/pkgs/by-name/tw/twm/package.nix
new file mode 100644
index 000000000000..20e1d9290e44
--- /dev/null
+++ b/pkgs/by-name/tw/twm/package.nix
@@ -0,0 +1,48 @@
+{ lib
+, darwin
+, fetchFromGitHub
+, stdenv
+, rustPlatform
+, openssl
+, pkg-config
+, nix-update-script
+, installShellFiles
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "twm";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "vinnymeller";
+    repo = "twm";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-SiwLqUq/gC8Tr31jjblLc9YP4yBi9HL38W83kgh7eJI=";
+  };
+
+  cargoHash = "sha256-BjQ7dDXHzX+O/V328TTwl9wGtpOq+NjOMRiZwb9O7ZU=";
+
+  nativeBuildInputs = [ pkg-config installShellFiles ];
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd twm \
+      --bash <($out/bin/twm --print-bash-completion) \
+      --zsh <($out/bin/twm --print-zsh-completion) \
+      --fish <($out/bin/twm --print-fish-completion)
+
+    $out/bin/twm --print-man > twm.1
+    installManPage twm.1
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Customizable workspace manager for tmux";
+    homepage = "https://github.com/vinnymeller/twm";
+    changelog = "https://github.com/vinnymeller/twm/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    license = lib.licenses.mit;
+    maintainers =  [ lib.maintainers.vinnymeller ];
+    mainProgram = "twm";
+  };
+}
diff --git a/pkgs/tools/misc/twm/default.nix b/pkgs/tools/misc/twm/default.nix
deleted file mode 100644
index 3625ceef80a9..000000000000
--- a/pkgs/tools/misc/twm/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, fetchFromGitHub
-, stdenv
-, rustPlatform
-, openssl
-, pkg-config
-, Security
-, nix-update-script
-, installShellFiles
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "twm";
-  version = "0.10.2";
-
-  src = fetchFromGitHub {
-    owner = "vinnymeller";
-    repo = "twm";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-qOOEeaxae7nYbvNzl3BEZkdjO69lgtGrrLS5Q7akN9U=";
-  };
-
-  cargoHash = "sha256-gJ5go9V8c97pQZICUD1ksLJhOyJXyVXAWssH3fhrRVQ=";
-
-  nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd twm \
-      --bash <($out/bin/twm --print-bash-completion) \
-      --zsh <($out/bin/twm --print-zsh-completion) \
-      --fish <($out/bin/twm --print-fish-completion)
-
-    $out/bin/twm --print-man > twm.1
-    installManPage twm.1
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Customizable workspace manager for tmux";
-    homepage = "https://github.com/vinnymeller/twm";
-    changelog = "https://github.com/vinnymeller/twm/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
-    license = lib.licenses.mit;
-    maintainers =  [ lib.maintainers.vinnymeller ];
-    mainProgram = "twm";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04534695cc86..cbbc7be7c0fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13198,10 +13198,6 @@ with pkgs;
 
   ttylog = callPackage ../tools/misc/ttylog { };
 
-  twm = callPackage ../tools/misc/twm {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   ipbt = callPackage ../tools/misc/ipbt { };
 
   tuckr = callPackage ../applications/misc/tuckr { };
