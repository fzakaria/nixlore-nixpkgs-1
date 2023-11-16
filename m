From: "x0ba" <dax@omg.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fonts: add github monaspace
Date: Thu, 16 Nov 2023 20:18:48 +0000
Message-ID: <267951.patch.1b8204e1cb03@nixpkgs.nixlore.dev>
In-Reply-To: <267951@nixpkgs.nixlore.dev>
References: <267951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267951/commits/1b8204e1cb03ee5958b470de840e377e49c40d37
X-GitHub-Login: x0ba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  7 ++++++
 pkgs/data/fonts/monaspace/default.nix | 34 +++++++++++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/data/fonts/monaspace/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 911f71a2cf05..7b609336467b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19397,6 +19397,13 @@
     githubId = 3992240;
     name = "Elijah Rum";
   };
+  x0ba = {
+    email = "daniel.xu.dev@gmail.com";
+    name = "Daniel Xu";
+    github = "x0ba";
+    githubId = 64868985;
+  };
+
   x3ro = {
     name = "^x3ro";
     email = "nix@x3ro.dev";
diff --git a/pkgs/data/fonts/monaspace/default.nix b/pkgs/data/fonts/monaspace/default.nix
new file mode 100644
index 000000000000..bfb362096b5a
--- /dev/null
+++ b/pkgs/data/fonts/monaspace/default.nix
@@ -0,0 +1,34 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "monaspace";
+  version = "1.000";
+
+  src = fetchzip {
+    url = "https://github.com/githubnext/monaspace/releases/download/v${version}/monaspace-v${version}.zip";
+    sha256 = "sha256-0mdqa9w1p6cmli6976v4wi0sw9r4p5prkj7lzfd1877wk11c9c73";
+    stripRoot = false;
+  };
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  doCheck = false;
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 -t $out/share/fonts/opentype/ *.otf
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An innovative superfamily of fonts for code";
+    homepage = "https://github.com/githubnext/monaspace";
+    license = [ licenses.sil ];
+    maintainers = [ maintainers.x0ba ];
+    platforms = platforms.all;
+  };
+}
