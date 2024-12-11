From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hyperssh: init at 5.0.3
Date: Wed, 11 Dec 2024 14:01:53 +0000
Message-ID: <364237.patch.29787eb92eb1@nixpkgs.nixlore.dev>
In-Reply-To: <364237@nixpkgs.nixlore.dev>
References: <364237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364237/commits/29787eb92eb1e712c9134e8aa5bbcb068b11ee09
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyperssh/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/hy/hyperssh/package.nix

diff --git a/pkgs/by-name/hy/hyperssh/package.nix b/pkgs/by-name/hy/hyperssh/package.nix
new file mode 100644
index 000000000000..55217d2e19aa
--- /dev/null
+++ b/pkgs/by-name/hy/hyperssh/package.nix
@@ -0,0 +1,41 @@
+{
+  buildNpmPackage,
+  fetchFromGitHub,
+  fetchurl,
+  lib,
+}:
+
+buildNpmPackage {
+  pname = "hyperssh";
+  version = "5.0.3";
+
+  npmDepsHash = "sha256-nT++cvYbY+zsebIaMZ0hUhK9pAX17GTbQyuixdCjojM=";
+
+  makeCacheWritable = true;
+
+  dontNpmBuild = true;
+
+  src = fetchFromGitHub {
+    owner = "mafintosh";
+    repo = "hyperssh";
+    rev = "v5.0.3";
+    hash = "sha256-vjPSNcQRsqu0ee0hownEE9y8dFf9dqaL7alGRc9WjcI=2";
+  };
+
+  patches = [
+    # TODO: remove after this is merged: https://github.com/mafintosh/hyperssh/pull/16
+    (fetchurl {
+      url = "https://github.com/mafintosh/hyperssh/commit/ad1d0e06a133e71c9df9f59dd5f805c49f46ec70.patch";
+      hash = "sha256-fUjgHHbZHgqokNg2fVVZCjoDA3LqSJiFzBwgA8Tt1m4=";
+    })
+  ];
+
+  meta = {
+    description = "Run SSH over hyperswarm";
+    homepage = "https://github.com/mafintosh/hyperssh";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ davhau ];
+    mainProgram = "hyperssh";
+    platforms = lib.platforms.all;
+  };
+}
