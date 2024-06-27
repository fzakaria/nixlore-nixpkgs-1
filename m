From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fx: migrate to by-name
Date: Thu, 27 Jun 2024 14:06:25 +0000
Message-ID: <322913.patch.6d0362c86f38@nixpkgs.nixlore.dev>
In-Reply-To: <322913@nixpkgs.nixlore.dev>
References: <322913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322913/commits/6d0362c86f38c26c51b627507519bf9f9eccd8fc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fx/fx/package.nix        | 33 +++++++++++++++++++++++++++
 pkgs/development/tools/fx/default.nix | 33 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/fx/fx/package.nix
 delete mode 100644 pkgs/development/tools/fx/default.nix

diff --git a/pkgs/by-name/fx/fx/package.nix b/pkgs/by-name/fx/fx/package.nix
new file mode 100644
index 000000000000..cdd3f7a8f7fb
--- /dev/null
+++ b/pkgs/by-name/fx/fx/package.nix
@@ -0,0 +1,33 @@
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
+
+buildGoModule rec {
+  pname = "fx";
+  version = "35.0.0";
+
+  src = fetchFromGitHub {
+    owner = "antonmedv";
+    repo = pname;
+    rev = version;
+    hash = "sha256-EirlA/gcW77UP9I4pVCjjG3pSYnCPw+idX9YS1izEpY=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  vendorHash = "sha256-h9BUL7b8rNmhVxmXL3CBF39WSkX+8eS2M9NDJhbPI0o=";
+
+  postInstall = ''
+    installShellCompletion --cmd fx \
+      --bash <($out/bin/fx --comp bash) \
+      --fish <($out/bin/fx --comp fish) \
+      --zsh <($out/bin/fx --comp zsh)
+  '';
+
+  meta = with lib; {
+    description = "Terminal JSON viewer";
+    mainProgram = "fx";
+    homepage = "https://github.com/antonmedv/fx";
+    changelog = "https://github.com/antonmedv/fx/releases/tag/${src.rev}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+  };
+}
diff --git a/pkgs/development/tools/fx/default.nix b/pkgs/development/tools/fx/default.nix
deleted file mode 100644
index cdd3f7a8f7fb..000000000000
--- a/pkgs/development/tools/fx/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
-
-buildGoModule rec {
-  pname = "fx";
-  version = "35.0.0";
-
-  src = fetchFromGitHub {
-    owner = "antonmedv";
-    repo = pname;
-    rev = version;
-    hash = "sha256-EirlA/gcW77UP9I4pVCjjG3pSYnCPw+idX9YS1izEpY=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  vendorHash = "sha256-h9BUL7b8rNmhVxmXL3CBF39WSkX+8eS2M9NDJhbPI0o=";
-
-  postInstall = ''
-    installShellCompletion --cmd fx \
-      --bash <($out/bin/fx --comp bash) \
-      --fish <($out/bin/fx --comp fish) \
-      --zsh <($out/bin/fx --comp zsh)
-  '';
-
-  meta = with lib; {
-    description = "Terminal JSON viewer";
-    mainProgram = "fx";
-    homepage = "https://github.com/antonmedv/fx";
-    changelog = "https://github.com/antonmedv/fx/releases/tag/${src.rev}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb3c68a62eec..749500898558 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5274,8 +5274,6 @@ with pkgs;
 
   futhark = haskell.lib.compose.justStaticExecutables haskellPackages.futhark;
 
-  fx = callPackage ../development/tools/fx { };
-
   tllist = callPackage ../development/libraries/tllist { };
 
   fcft = callPackage ../development/libraries/fcft { };
