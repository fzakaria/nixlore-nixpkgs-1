From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hyper-cmd-utils: init at 1.0.0
Date: Wed, 11 Dec 2024 14:01:55 +0000
Message-ID: <364237.patch.5acaab373b55@nixpkgs.nixlore.dev>
In-Reply-To: <364237@nixpkgs.nixlore.dev>
References: <364237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364237/commits/5acaab373b55d8d15c054d20d7123bf69173daed
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyper-cmd-utils/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyper-cmd-utils/package.nix

diff --git a/pkgs/by-name/hy/hyper-cmd-utils/package.nix b/pkgs/by-name/hy/hyper-cmd-utils/package.nix
new file mode 100644
index 000000000000..41d922e864c3
--- /dev/null
+++ b/pkgs/by-name/hy/hyper-cmd-utils/package.nix
@@ -0,0 +1,41 @@
+{
+  buildNpmPackage,
+  lib,
+  fetchurl,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage {
+  pname = "hyper-cmd-utils";
+  version = "1.0.0";
+
+  npmDepsHash = "sha256-FgUIHdmmeRhVoXisc2WdWUNA76vzFCfkM58RpqLoK5s=";
+
+  dontNpmBuild = true;
+
+  makeCacheWritable = true;
+
+  src = fetchFromGitHub {
+    owner = "holepunchto";
+    repo = "hyper-cmd-utils";
+    rev = "b8f1da1a1f4bc28ff9dbdbb6f4d777c2378d6137";
+    hash = "sha256-fQkXCor6Fnl0E5XAgIm7SP4Nq6oTHdQtKFEbvXoXx9A=";
+  };
+
+  patches = [
+    # TODO: remove after this is merged: https://github.com/holepunchto/hyper-cmd-utils/pull/6
+    (fetchurl {
+      url = "https://github.com/holepunchto/hyper-cmd-utils/commit/9bec5ca0a58fc9ba263afe750134f82e7e1c30c4.patch";
+      hash = "sha256-p32r5y8PnROePbpsBLYza1+lGR2n0amSdo8qDWhyYxo=";
+    })
+  ];
+
+  meta = {
+    description = "HyperCmd Utils";
+    homepage = "https://github.com/holepunchto/hyper-cmd-utils";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ davhau ];
+    mainProgram = "hyper-cmd-utils";
+    platforms = lib.platforms.all;
+  };
+}
