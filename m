From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gzdoom: 4.14.0 -> 4.14.1
Date: Mon, 03 Mar 2025 00:43:00 +0000
Message-ID: <386525.patch.e206e510e9bc@nixpkgs.nixlore.dev>
In-Reply-To: <386525@nixpkgs.nixlore.dev>
References: <386525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386525/commits/e206e510e9bc8914a2b1192aa622b0fd0bf90880
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gzdoom/package.nix         |  6 ++----
 pkgs/by-name/gz/gzdoom/string_format.patch | 13 -------------
 2 files changed, 2 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/gz/gzdoom/string_format.patch

diff --git a/pkgs/by-name/gz/gzdoom/package.nix b/pkgs/by-name/gz/gzdoom/package.nix
index 0a71bda14202..f4fd2bc7d95a 100644
--- a/pkgs/by-name/gz/gzdoom/package.nix
+++ b/pkgs/by-name/gz/gzdoom/package.nix
@@ -25,18 +25,16 @@
 
 stdenv.mkDerivation rec {
   pname = "gzdoom";
-  version = "4.14.0";
+  version = "4.14.1";
 
   src = fetchFromGitHub {
     owner = "ZDoom";
     repo = "gzdoom";
     rev = "g${version}";
     fetchSubmodules = true;
-    hash = "sha256-+gLWt1qBKl8xGK6sALnjqPuXcBexjWKbEkbRMFtLcbE=";
+    hash = "sha256-Hrqi2xpyMGcTJ2rI59EpcEtoJ+gCGmwEy+F396M3f/4=";
   };
 
-  patches = [ ./string_format.patch ];
-
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/gz/gzdoom/string_format.patch b/pkgs/by-name/gz/gzdoom/string_format.patch
deleted file mode 100644
index 8aa655c7acaa..000000000000
--- a/pkgs/by-name/gz/gzdoom/string_format.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/common/engine/i_net.cpp b/src/common/engine/i_net.cpp
-index ad106bbc4..0a67062a0 100644
---- a/src/common/engine/i_net.cpp
-+++ b/src/common/engine/i_net.cpp
-@@ -1072,7 +1072,7 @@ void I_NetError(const char* error)
- {
- 	doomcom.numnodes = 0;
- 	StartWindow->NetClose();
--	I_FatalError(error);
-+	I_FatalError("%s", error);
- }
- 
- // todo: later these must be dispatched by the main menu, not the start screen.
