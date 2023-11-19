From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyanrip: 0.9.0 -> 0.9.2
Date: Sun, 19 Nov 2023 07:42:05 +0000
Message-ID: <268459.patch.b021130d477f@nixpkgs.nixlore.dev>
In-Reply-To: <268459@nixpkgs.nixlore.dev>
References: <268459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268459/commits/b021130d477f90e7ad42bf27ca311f586368f3ab
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also convert to pkgs/by-name and reformat.
---
 pkgs/applications/audio/cyanrip/default.nix | 34 ----------------
 pkgs/by-name/cy/cyanrip/package.nix         | 45 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 45 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/applications/audio/cyanrip/default.nix
 create mode 100644 pkgs/by-name/cy/cyanrip/package.nix

diff --git a/pkgs/applications/audio/cyanrip/default.nix b/pkgs/applications/audio/cyanrip/default.nix
deleted file mode 100644
index 1828858b3cdb..000000000000
--- a/pkgs/applications/audio/cyanrip/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, ffmpeg-headless
-, libcdio
-, libcdio-paranoia
-, libmusicbrainz5
-, curl
-}:
-stdenv.mkDerivation rec {
-  pname = "cyanrip";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "cyanreg";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-gH/rWTRYX10Q2Y9oSaMu0bOy3SMbcSNmH3dkXHFAw90";
-  };
-
-  nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ ffmpeg-headless libcdio libcdio-paranoia libmusicbrainz5 curl ];
-
-  meta = with lib; {
-    homepage = "https://github.com/cyanreg/cyanrip";
-    description = "Bule-ish CD ripper";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.all;
-    maintainers = [ maintainers.zane ];
-  };
-}
diff --git a/pkgs/by-name/cy/cyanrip/package.nix b/pkgs/by-name/cy/cyanrip/package.nix
new file mode 100644
index 000000000000..9626224b4f99
--- /dev/null
+++ b/pkgs/by-name/cy/cyanrip/package.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, ffmpeg-headless
+, libcdio
+, libcdio-paranoia
+, libmusicbrainz5
+, curl
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cyanrip";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "cyanreg";
+    repo = "cyanrip";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sWgHf8S4GZDAIvMUf5KvGy2y0JcUbRS53IjArdgokqc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    ffmpeg-headless
+    libcdio
+    libcdio-paranoia
+    libmusicbrainz5
+    curl
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cyanreg/cyanrip";
+    description = "Bule-ish CD ripper";
+    license = licenses.lgpl21Plus;
+    platforms = platforms.all;
+    maintainers = [ maintainers.zane ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10dade171a1d..0357dd09d2a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30837,8 +30837,6 @@ with pkgs;
 
   cyan = callPackage ../applications/graphics/cyan { };
 
-  cyanrip = callPackage ../applications/audio/cyanrip { };
-
   centerim = callPackage ../applications/networking/instant-messengers/centerim { };
 
   chatty = callPackage ../applications/networking/instant-messengers/chatty { };
