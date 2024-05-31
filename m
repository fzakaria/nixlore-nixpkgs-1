From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hurl: moved to pkgs/by-name
Date: Fri, 31 May 2024 14:31:01 +0000
Message-ID: <316173.patch.e8ebedab9c0c@nixpkgs.nixlore.dev>
In-Reply-To: <316173@nixpkgs.nixlore.dev>
References: <316173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316173/commits/e8ebedab9c0c1db034e005b51c5cc5cb007f995c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurl/package.nix       | 59 ++++++++++++++++++++++++++
 pkgs/tools/networking/hurl/default.nix | 59 --------------------------
 pkgs/top-level/all-packages.nix        |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/hu/hurl/package.nix
 delete mode 100644 pkgs/tools/networking/hurl/default.nix

diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
new file mode 100644
index 000000000000..bb40d40896a7
--- /dev/null
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, rustPlatform
+, fetchFromGitHub
+, pkg-config
+, installShellFiles
+, libxml2
+, openssl
+, stdenv
+, curl
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hurl";
+  version = "4.3.0";
+
+  src = fetchFromGitHub {
+    owner = "Orange-OpenSource";
+    repo = pname;
+    rev = version;
+    hash = "sha256-gSkiNwRR47CZ1YjVa5o8EByCzWBAYPfsMRXydTwFwp0=";
+  };
+
+  cargoHash = "sha256-dY00xcMnOCWhdRzC+3mTHSIqeYEPUDBJeYd/GiLM/38=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libxml2
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    curl
+  ];
+
+  # Tests require network access to a test server
+  doCheck = false;
+
+  postInstall = ''
+    installManPage docs/manual/hurl.1 docs/manual/hurlfmt.1
+    installShellCompletion --cmd hurl \
+      --bash completions/hurl.bash \
+      --zsh completions/_hurl \
+      --fish completions/hurl.fish
+
+    installShellCompletion --cmd hurlfmt \
+      --zsh completions/_hurlfmt
+  '';
+
+  meta = with lib; {
+    description = "Command line tool that performs HTTP requests defined in a simple plain text format";
+    homepage = "https://hurl.dev/";
+    changelog = "https://github.com/Orange-OpenSource/hurl/blob/${version}/CHANGELOG.md";
+    maintainers = with maintainers; [ eonpatapon figsoda ];
+    license = licenses.asl20;
+    mainProgram = "hurl";
+  };
+}
diff --git a/pkgs/tools/networking/hurl/default.nix b/pkgs/tools/networking/hurl/default.nix
deleted file mode 100644
index bb40d40896a7..000000000000
--- a/pkgs/tools/networking/hurl/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, installShellFiles
-, libxml2
-, openssl
-, stdenv
-, curl
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "hurl";
-  version = "4.3.0";
-
-  src = fetchFromGitHub {
-    owner = "Orange-OpenSource";
-    repo = pname;
-    rev = version;
-    hash = "sha256-gSkiNwRR47CZ1YjVa5o8EByCzWBAYPfsMRXydTwFwp0=";
-  };
-
-  cargoHash = "sha256-dY00xcMnOCWhdRzC+3mTHSIqeYEPUDBJeYd/GiLM/38=";
-
-  nativeBuildInputs = [
-    pkg-config
-    installShellFiles
-  ];
-
-  buildInputs = [
-    libxml2
-    openssl
-  ] ++ lib.optionals stdenv.isDarwin [
-    curl
-  ];
-
-  # Tests require network access to a test server
-  doCheck = false;
-
-  postInstall = ''
-    installManPage docs/manual/hurl.1 docs/manual/hurlfmt.1
-    installShellCompletion --cmd hurl \
-      --bash completions/hurl.bash \
-      --zsh completions/_hurl \
-      --fish completions/hurl.fish
-
-    installShellCompletion --cmd hurlfmt \
-      --zsh completions/_hurlfmt
-  '';
-
-  meta = with lib; {
-    description = "Command line tool that performs HTTP requests defined in a simple plain text format";
-    homepage = "https://hurl.dev/";
-    changelog = "https://github.com/Orange-OpenSource/hurl/blob/${version}/CHANGELOG.md";
-    maintainers = with maintainers; [ eonpatapon figsoda ];
-    license = licenses.asl20;
-    mainProgram = "hurl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e023ef95976..598f74de52fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9011,8 +9011,6 @@ with pkgs;
 
   hue-plus = libsForQt5.callPackage ../applications/misc/hue-plus { };
 
-  hurl = callPackage ../tools/networking/hurl { };
-
   hubicfuse = callPackage ../tools/filesystems/hubicfuse { };
 
   humanfriendly = with python3Packages; toPythonApplication humanfriendly;
