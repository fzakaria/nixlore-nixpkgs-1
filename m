From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] hyperbeam: init at 3.0.2
Date: Wed, 11 Dec 2024 14:01:56 +0000
Message-ID: <364237.patch.6e3ba56ec30b@nixpkgs.nixlore.dev>
In-Reply-To: <364237@nixpkgs.nixlore.dev>
References: <364237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364237/commits/6e3ba56ec30bbf95ca7beea9098ba5c71d9194de
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperbeam/package.nix | 39 +++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyperbeam/package.nix

diff --git a/pkgs/by-name/hy/hyperbeam/package.nix b/pkgs/by-name/hy/hyperbeam/package.nix
new file mode 100644
index 000000000000..883c65e0c0c9
--- /dev/null
+++ b/pkgs/by-name/hy/hyperbeam/package.nix
@@ -0,0 +1,39 @@
+{
+  buildNpmPackage,
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "hyperbeam";
+  version = "3.0.2";
+
+  npmDepsHash = "sha256-ZZX3BOtSSiLvAEcWuKiUMHrYOt8N6SYYQ+QGzbprL3E=";
+
+  dontNpmBuild = true;
+
+  src = fetchFromGitHub {
+    owner = "holepunchto";
+    repo = "hyperbeam";
+    rev = "v${version}";
+    hash = "sha256-g3eGuol3g1yfGHDSzI1wQXMxJudGCt4PHHdmtiRQS/Q=";
+  };
+
+  patches = [
+    # TODO: remove after this is merged: https://github.com/holepunchto/hyperbeam/pull/22
+    (fetchurl {
+      url = "https://github.com/holepunchto/hyperbeam/commit/e84e4be979bf89d8e8042878d2beb5c1a5dbf946.patch";
+      hash = "sha256-AdXmfti9/08kRYuL1l4gXmvSV7bV0kE72Pf/bNqiFQw=";
+    })
+  ];
+
+  meta = {
+    description = "A 1-1 end-to-end encrypted internet pipe powered by Hyperswarm ";
+    homepage = "https://github.com/holepunchto/hyperbeam";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ davhau ];
+    mainProgram = "hyperbeam";
+    platforms = lib.platforms.all;
+  };
+}
