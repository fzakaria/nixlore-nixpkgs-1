From: "Chris Montgomery" <chmont@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] beetsPackages.extrafiles: remove broken/unmaintained plugin
Date: Fri, 22 Nov 2024 07:37:36 +0000
Message-ID: <358086.patch.a75c56567c36@nixpkgs.nixlore.dev>
In-Reply-To: <358086@nixpkgs.nixlore.dev>
References: <358086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358086/commits/a75c56567c36ad2f9eb279fd9fd42c8820685a3a
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in a comment in the package expression, the third-party `extrafiles`
plugin has not been maintained since 2020 and has been broken since the release
of beets version 2.0.0 in May 2024.

Since the `beets-stable` package has been updated to version 2.0.0, it is no
longer feasible to keep `beetsPackages.extrafiles` around.
---
 pkgs/tools/audio/beets/default.nix            |  3 +-
 pkgs/tools/audio/beets/plugins/extrafiles.nix | 39 -------------------
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/tools/audio/beets/plugins/extrafiles.nix

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 85244c0e0b89..7300a8029f54 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -55,5 +55,6 @@ lib.makeExtensible (self: {
 
   alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
   copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
-  extrafiles = callPackage ./plugins/extrafiles.nix { beets = self.beets-minimal; };
+
+  extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
 })
diff --git a/pkgs/tools/audio/beets/plugins/extrafiles.nix b/pkgs/tools/audio/beets/plugins/extrafiles.nix
deleted file mode 100644
index 829d55c257e5..000000000000
--- a/pkgs/tools/audio/beets/plugins/extrafiles.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, fetchFromGitHub, beets, python3Packages }:
-
-python3Packages.buildPythonApplication {
-  pname = "beets-extrafiles";
-  version = "unstable-2020-12-13";
-
-  src = fetchFromGitHub {
-    repo = "beets-extrafiles";
-    owner = "Holzhaus";
-    rev = "a1d6ef9a9682b6bf7af9483541e56a3ff12247b8";
-    sha256 = "sha256-ajuEbieWjTCNjdRZuGUwvStZwjx260jmY0m+ZqNd7ec=";
-  };
-
-  postPatch = ''
-    sed -i -e '/install_requires/,/\]/{/beets/d}' setup.py
-    sed -i -e '/namespace_packages/d' setup.py
-    sed -i -e 's/mediafile~=0.6.0/mediafile>=0.6.0/' setup.py
-  '';
-
-  propagatedBuildInputs = with python3Packages; [ mediafile ];
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-    beets
-  ];
-
-  preCheck = ''
-    HOME="$(mktemp -d)"
-  '';
-
-  meta = {
-    homepage = "https://github.com/Holzhaus/beets-extrafiles";
-    description = "Plugin for beets that copies additional files and directories during the import process";
-    license = lib.licenses.mit;
-    inherit (beets.meta) platforms;
-    # Upstream hasn't had commits since 2020, build is broken since beets 2.0.0
-    broken = true;
-  };
-}
