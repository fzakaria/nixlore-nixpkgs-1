From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] git-standup: modenize, migrate to by-name
Date: Wed, 15 May 2024 05:05:46 +0000
Message-ID: <311853.patch.4e7ef76a3a3f@nixpkgs.nixlore.dev>
In-Reply-To: <311853@nixpkgs.nixlore.dev>
References: <311853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311853/commits/4e7ef76a3a3f8586f25a3142a75c689795747415
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git-standup: remove from top-level
---
 .../git-standup/default.nix                   | 33 -------------------
 pkgs/by-name/gi/git-standup/package.nix       | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-standup/default.nix
 create mode 100644 pkgs/by-name/gi/git-standup/package.nix

diff --git a/pkgs/applications/version-management/git-standup/default.nix b/pkgs/applications/version-management/git-standup/default.nix
deleted file mode 100644
index f88733914e4a..000000000000
--- a/pkgs/applications/version-management/git-standup/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, git }:
-
-stdenv.mkDerivation rec {
-  pname = "git-standup";
-  version = "2.3.2";
-
-  src = fetchFromGitHub {
-    owner = "kamranahmedse";
-    repo = pname;
-    rev = version;
-    sha256 = "1xnn0jjha56v7l2vj45zzxncl6m5x2hq6nkffgc1bcikhp1pidn7";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    install -Dm755 -t $out/bin git-standup
-
-    wrapProgram $out/bin/git-standup \
-      --prefix PATH : "${lib.makeBinPath [ git ]}"
-  '';
-
-  meta = with lib; {
-    description = "Recall what you did on the last working day";
-    homepage = "https://github.com/kamranahmedse/git-standup";
-    license = licenses.mit;
-    maintainers = with lib.maintainers; [ sigmanificient ];
-    platforms = platforms.all;
-    mainProgram = "git-standup";
-  };
-}
diff --git a/pkgs/by-name/gi/git-standup/package.nix b/pkgs/by-name/gi/git-standup/package.nix
new file mode 100644
index 000000000000..d40d100869ee
--- /dev/null
+++ b/pkgs/by-name/gi/git-standup/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, git }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "git-standup";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "kamranahmedse";
+    repo = "git-standup";
+    rev = finalAttrs.version;
+    sha256 = "1xnn0jjha56v7l2vj45zzxncl6m5x2hq6nkffgc1bcikhp1pidn7";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    install -Dm755 -t $out/bin git-standup
+
+    wrapProgram $out/bin/git-standup \
+      --prefix PATH : "${lib.makeBinPath [ git ]}"
+  '';
+
+  meta = {
+    description = "Recall what you did on the last working day";
+    homepage = "https://github.com/kamranahmedse/git-standup";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    platforms = lib.platforms.all;
+    mainProgram = "git-standup";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a7dda56db21..6c78f2865fb2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2441,8 +2441,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  git-standup = callPackage ../applications/version-management/git-standup { };
-
   git-stree = callPackage ../applications/version-management/git-stree { };
 
   git-subrepo = callPackage ../applications/version-management/git-subrepo { };
