From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] soju: migrate to pkgs/by-name
Date: Thu, 23 May 2024 21:36:15 +0000
Message-ID: <314102.patch.8bdc233bb4f7@nixpkgs.nixlore.dev>
In-Reply-To: <314102@nixpkgs.nixlore.dev>
References: <314102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314102/commits/8bdc233bb4f79f61e1defada6756c3ba703d4c65
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/soju/default.nix | 55 -------------------
 pkgs/by-name/so/soju/package.nix              | 55 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 55 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/applications/networking/soju/default.nix
 create mode 100644 pkgs/by-name/so/soju/package.nix

diff --git a/pkgs/applications/networking/soju/default.nix b/pkgs/applications/networking/soju/default.nix
deleted file mode 100644
index f8d6e3044314..000000000000
--- a/pkgs/applications/networking/soju/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromSourcehut
-, installShellFiles
-, scdoc
-}:
-
-buildGoModule rec {
-  pname = "soju";
-  version = "0.7.0";
-
-  src = fetchFromSourcehut {
-    owner = "~emersion";
-    repo = "soju";
-    rev = "v${version}";
-    hash = "sha256-nzaYa4h+UZcP6jqFHxVjgQ/F3q9aOeOPgVKFWBy6Fag=";
-  };
-
-  vendorHash = "sha256-JLght6bOrtc/VP3tfQboASa68VL2GGBTdK02DOC5EQk=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    scdoc
-  ];
-
-  ldflags = [ "-s" "-w" ];
-
-  postBuild = ''
-    make doc/soju.1 doc/sojuctl.1
-  '';
-
-  postInstall = ''
-    installManPage doc/soju.1 doc/sojuctl.1
-  '';
-
-  preCheck = ''
-    # Disable a test that requires an additional service.
-    rm database/postgres_test.go
-  '';
-
-  meta = with lib; {
-    description = "A user-friendly IRC bouncer";
-    longDescription = ''
-      soju is a user-friendly IRC bouncer. soju connects to upstream IRC servers
-      on behalf of the user to provide extra functionality. soju supports many
-      features such as multiple users, numerous IRCv3 extensions, chat history
-      playback and detached channels. It is well-suited for both small and large
-      deployments.
-    '';
-    homepage = "https://soju.im";
-    changelog = "https://git.sr.ht/~emersion/soju/refs/${src.rev}";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ azahi malte-v ];
-  };
-}
diff --git a/pkgs/by-name/so/soju/package.nix b/pkgs/by-name/so/soju/package.nix
new file mode 100644
index 000000000000..f8d6e3044314
--- /dev/null
+++ b/pkgs/by-name/so/soju/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, buildGoModule
+, fetchFromSourcehut
+, installShellFiles
+, scdoc
+}:
+
+buildGoModule rec {
+  pname = "soju";
+  version = "0.7.0";
+
+  src = fetchFromSourcehut {
+    owner = "~emersion";
+    repo = "soju";
+    rev = "v${version}";
+    hash = "sha256-nzaYa4h+UZcP6jqFHxVjgQ/F3q9aOeOPgVKFWBy6Fag=";
+  };
+
+  vendorHash = "sha256-JLght6bOrtc/VP3tfQboASa68VL2GGBTdK02DOC5EQk=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  ldflags = [ "-s" "-w" ];
+
+  postBuild = ''
+    make doc/soju.1 doc/sojuctl.1
+  '';
+
+  postInstall = ''
+    installManPage doc/soju.1 doc/sojuctl.1
+  '';
+
+  preCheck = ''
+    # Disable a test that requires an additional service.
+    rm database/postgres_test.go
+  '';
+
+  meta = with lib; {
+    description = "A user-friendly IRC bouncer";
+    longDescription = ''
+      soju is a user-friendly IRC bouncer. soju connects to upstream IRC servers
+      on behalf of the user to provide extra functionality. soju supports many
+      features such as multiple users, numerous IRCv3 extensions, chat history
+      playback and detached channels. It is well-suited for both small and large
+      deployments.
+    '';
+    homepage = "https://soju.im";
+    changelog = "https://git.sr.ht/~emersion/soju/refs/${src.rev}";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ azahi malte-v ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3ec0b320ab5..26059dc282d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6194,8 +6194,6 @@ with pkgs;
 
   socklog = callPackage ../tools/system/socklog { };
 
-  soju = callPackage ../applications/networking/soju { };
-
   spacevim = callPackage ../applications/editors/spacevim { };
 
   srvc = callPackage ../applications/version-management/srvc { };
