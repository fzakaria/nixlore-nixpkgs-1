From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] stenc: 1.1.1 -> 2.0.0
Date: Wed, 08 Jan 2025 22:42:55 +0000
Message-ID: <372236.patch.24fa239c8cf1@nixpkgs.nixlore.dev>
In-Reply-To: <372236@nixpkgs.nixlore.dev>
References: <372236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372236/commits/24fa239c8cf1c183a32bae1f64b8bb5def0d5ba7
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stenc/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/stenc/package.nix b/pkgs/by-name/st/stenc/package.nix
index b1d15c56f65b..0810cf135b77 100644
--- a/pkgs/by-name/st/stenc/package.nix
+++ b/pkgs/by-name/st/stenc/package.nix
@@ -4,27 +4,31 @@
   fetchFromGitHub,
   gitUpdater,
   autoreconfHook,
+  pkg-config,
+  pandoc,
 }:
 
 stdenv.mkDerivation rec {
   pname = "stenc";
-  version = "1.1.1";
+  version = "2.0.0";
+
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "scsitape";
     repo = "stenc";
-    rev = version;
-    sha256 = "GcCRVkv+1mREq3MhMRn5fICthwI4WRQJSP6InuzxP1Q=";
+    tag = version;
+    sha256 = "sha256-L0g285H8bf3g+HDYUDRWBZMOBCnWz3Vm38Ijttu404U=";
   };
 
-  postPatch = ''
-    # Fix gcc-13 build by pulling missing header. UPstream also fixed it
-    # in next major version, but there are many other patch dependencies.
-    # TODO: remove on next major version update
-    sed -e '1i #include <cstdint>' -i src/scsiencrypt.h
-  '';
-
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    pandoc
+  ];
 
   passthru.updateScript = gitUpdater { };
 
