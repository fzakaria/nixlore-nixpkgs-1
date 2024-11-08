From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mutagen: move to by-name
Date: Fri, 08 Nov 2024 21:19:14 +0000
Message-ID: <354597.patch.1ca68818d1d7@nixpkgs.nixlore.dev>
In-Reply-To: <354597@nixpkgs.nixlore.dev>
References: <354597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354597/commits/1ca68818d1d77788f039342ebab9996c5022c074
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutagen/package.nix | 74 +++++++++++++++++++++++++++++
 pkgs/tools/misc/mutagen/default.nix | 74 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 74 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/mu/mutagen/package.nix
 delete mode 100644 pkgs/tools/misc/mutagen/default.nix

diff --git a/pkgs/by-name/mu/mutagen/package.nix b/pkgs/by-name/mu/mutagen/package.nix
new file mode 100644
index 000000000000..7a207effd8c9
--- /dev/null
+++ b/pkgs/by-name/mu/mutagen/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchzip,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "mutagen";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "mutagen-io";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-/UigWQMk+VDMGna/ixctU8MR7VNPpOTOGNUtuYx8DS0=";
+  };
+
+  vendorHash = "sha256-J92LzjIsLlBOhnkWrp8MRgoe+4NzXyBgqQRigse5GQk=";
+
+  agents = fetchzip {
+    name = "mutagen-agents-${version}";
+    # The package architecture does not matter since all packages contain identical mutagen-agents.tar.gz.
+    url = "https://github.com/mutagen-io/mutagen/releases/download/v${version}/mutagen_linux_amd64_v${version}.tar.gz";
+    stripRoot = false;
+    postFetch = ''
+      rm $out/mutagen # Keep only mutagen-agents.tar.gz.
+    '';
+    hash = "sha256-EGMBsv6WjmWj/tOhtOORd6eqHmdfJb5pxPrb3zr/ynI=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  doCheck = false;
+
+  subPackages = [
+    "cmd/mutagen"
+    "cmd/mutagen-agent"
+  ];
+
+  tags = [
+    "mutagencli"
+    "mutagenagent"
+  ];
+
+  postInstall =
+    ''
+      install -d $out/libexec
+      ln -s ${agents}/mutagen-agents.tar.gz $out/libexec/
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      $out/bin/mutagen generate \
+        --bash-completion-script mutagen.bash \
+        --fish-completion-script mutagen.fish \
+        --zsh-completion-script mutagen.zsh
+
+      installShellCompletion \
+        --cmd mutagen \
+        --bash mutagen.bash \
+        --fish mutagen.fish \
+        --zsh mutagen.zsh
+    '';
+
+  meta = with lib; {
+    description = "Make remote development work with your local tools";
+    homepage = "https://mutagen.io/";
+    changelog = "https://github.com/mutagen-io/mutagen/releases/tag/v${version}";
+    maintainers = [ ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/tools/misc/mutagen/default.nix b/pkgs/tools/misc/mutagen/default.nix
deleted file mode 100644
index 7a207effd8c9..000000000000
--- a/pkgs/tools/misc/mutagen/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchzip,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "mutagen";
-  version = "0.18.0";
-
-  src = fetchFromGitHub {
-    owner = "mutagen-io";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-/UigWQMk+VDMGna/ixctU8MR7VNPpOTOGNUtuYx8DS0=";
-  };
-
-  vendorHash = "sha256-J92LzjIsLlBOhnkWrp8MRgoe+4NzXyBgqQRigse5GQk=";
-
-  agents = fetchzip {
-    name = "mutagen-agents-${version}";
-    # The package architecture does not matter since all packages contain identical mutagen-agents.tar.gz.
-    url = "https://github.com/mutagen-io/mutagen/releases/download/v${version}/mutagen_linux_amd64_v${version}.tar.gz";
-    stripRoot = false;
-    postFetch = ''
-      rm $out/mutagen # Keep only mutagen-agents.tar.gz.
-    '';
-    hash = "sha256-EGMBsv6WjmWj/tOhtOORd6eqHmdfJb5pxPrb3zr/ynI=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  doCheck = false;
-
-  subPackages = [
-    "cmd/mutagen"
-    "cmd/mutagen-agent"
-  ];
-
-  tags = [
-    "mutagencli"
-    "mutagenagent"
-  ];
-
-  postInstall =
-    ''
-      install -d $out/libexec
-      ln -s ${agents}/mutagen-agents.tar.gz $out/libexec/
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      $out/bin/mutagen generate \
-        --bash-completion-script mutagen.bash \
-        --fish-completion-script mutagen.fish \
-        --zsh-completion-script mutagen.zsh
-
-      installShellCompletion \
-        --cmd mutagen \
-        --bash mutagen.bash \
-        --fish mutagen.fish \
-        --zsh mutagen.zsh
-    '';
-
-  meta = with lib; {
-    description = "Make remote development work with your local tools";
-    homepage = "https://mutagen.io/";
-    changelog = "https://github.com/mutagen-io/mutagen/releases/tag/v${version}";
-    maintainers = [ ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index feb6b38faef3..f861bf35a4b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10051,8 +10051,6 @@ with pkgs;
 
   munge = callPackage ../tools/security/munge { };
 
-  mutagen = callPackage ../tools/misc/mutagen { };
-
   mutagen-compose = callPackage ../tools/misc/mutagen-compose { };
 
   mycli = callPackage ../tools/admin/mycli { };
