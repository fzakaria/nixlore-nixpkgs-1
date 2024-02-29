From: "Alex Chen" <awchen@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add faust2sndfile
Date: Thu, 29 Feb 2024 09:59:55 +0000
Message-ID: <292302.patch.62b5362dc31c@nixpkgs.nixlore.dev>
In-Reply-To: <292302@nixpkgs.nixlore.dev>
References: <292302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292302/commits/62b5362dc31c4594ce01d8342d2bd9a0b54a6ebb
X-GitHub-Login: awjchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/faust/faust2sndfile.nix             | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/audio/faust/faust2sndfile.nix

diff --git a/pkgs/applications/audio/faust/faust2sndfile.nix b/pkgs/applications/audio/faust/faust2sndfile.nix
new file mode 100644
index 000000000000..821fec90f739
--- /dev/null
+++ b/pkgs/applications/audio/faust/faust2sndfile.nix
@@ -0,0 +1,25 @@
+{ faust
+, flac
+, lame
+, libmpg123
+, libogg
+, libopus
+, libsndfile
+, libvorbis
+}:
+
+faust.wrapWithBuildEnv {
+
+  baseName = "faust2sndfile";
+
+  propagatedBuildInputs = [
+    flac
+    lame
+    libmpg123
+    libogg
+    libopus
+    libsndfile
+    libvorbis
+  ];
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3eb23f160f6d..0e8a9c53c38e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40012,6 +40012,8 @@ with pkgs;
 
   faust2lv2 = libsForQt5.callPackage ../applications/audio/faust/faust2lv2.nix { };
 
+  faust2sndfile = callPackage ../applications/audio/faust/faust2sndfile.nix { };
+
   faustlive = callPackage ../applications/audio/faust/faustlive.nix { };
 
   faustPhysicalModeling = callPackage ../applications/audio/faustPhysicalModeling  { };
