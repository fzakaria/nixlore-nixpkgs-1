From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] act: migrate to by-name
Date: Sun, 01 Sep 2024 13:16:08 +0000
Message-ID: <338802.patch.1cd96300d546@nixpkgs.nixlore.dev>
In-Reply-To: <338802@nixpkgs.nixlore.dev>
References: <338802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338802/commits/1cd96300d546fcc59676d97fe048a5566b2cc13d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix             | 35 +++++++++++++++++++++
 pkgs/development/tools/misc/act/default.nix | 35 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ac/act/package.nix
 delete mode 100644 pkgs/development/tools/misc/act/default.nix

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
new file mode 100644
index 000000000000..33e286e13673
--- /dev/null
+++ b/pkgs/by-name/ac/act/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, buildGoModule
+}:
+
+buildGoModule rec {
+  pname = "act";
+  version = "0.2.66";
+
+  src = fetchFromGitHub {
+    owner = "nektos";
+    repo = pname;
+    rev = "refs/tags/v${version}";
+    hash = "sha256-84ssbd0qF0p2x+cFYwYNW4P79KSZqhvF4Zd6wlRhgLo=";
+  };
+
+  vendorHash = "sha256-fzGnswfzvKhzs7iYnsiQb1c+TTk9+113uj7ryOAvUJk=";
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Run your GitHub Actions locally";
+    mainProgram = "act";
+    homepage = "https://github.com/nektos/act";
+    changelog = "https://github.com/nektos/act/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Br1ght0ne kashw2 ];
+  };
+}
diff --git a/pkgs/development/tools/misc/act/default.nix b/pkgs/development/tools/misc/act/default.nix
deleted file mode 100644
index 33e286e13673..000000000000
--- a/pkgs/development/tools/misc/act/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, fetchFromGitHub
-, buildGoModule
-}:
-
-buildGoModule rec {
-  pname = "act";
-  version = "0.2.66";
-
-  src = fetchFromGitHub {
-    owner = "nektos";
-    repo = pname;
-    rev = "refs/tags/v${version}";
-    hash = "sha256-84ssbd0qF0p2x+cFYwYNW4P79KSZqhvF4Zd6wlRhgLo=";
-  };
-
-  vendorHash = "sha256-fzGnswfzvKhzs7iYnsiQb1c+TTk9+113uj7ryOAvUJk=";
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "Run your GitHub Actions locally";
-    mainProgram = "act";
-    homepage = "https://github.com/nektos/act";
-    changelog = "https://github.com/nektos/act/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne kashw2 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cd1a2b1d431..a097b01bb24c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1488,8 +1488,6 @@ with pkgs;
 
   acquire = with python3Packages; toPythonApplication acquire;
 
-  act = callPackage ../development/tools/misc/act { };
-
   actdiag = with python3.pkgs; toPythonApplication actdiag;
 
   actkbd = callPackage ../tools/system/actkbd { };
