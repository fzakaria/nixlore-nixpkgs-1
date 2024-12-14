From: "kyuno" <kyuno@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add capacities.io
Date: Sat, 14 Dec 2024 18:08:39 +0000
Message-ID: <365228.patch.c361efe93690@nixpkgs.nixlore.dev>
In-Reply-To: <365228@nixpkgs.nixlore.dev>
References: <365228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365228/commits/c361efe93690d107fa8075faf2090d7623828369
X-GitHub-Login: innocent-rs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/capacities.io/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/ca/capacities.io/package.nix

diff --git a/pkgs/by-name/ca/capacities.io/package.nix b/pkgs/by-name/ca/capacities.io/package.nix
new file mode 100644
index 000000000000..a2a7bc53e578
--- /dev/null
+++ b/pkgs/by-name/ca/capacities.io/package.nix
@@ -0,0 +1,16 @@
+{
+  appimageTools,
+  fetchurl
+}:
+let
+  pname = "capacities.io";
+  version = "1.43.47";
+
+  src = fetchurl {
+    url = "https://capacities-desktop-app.fra1.cdn.digitaloceanspaces.com/Capacities-1.43.47.AppImage";
+    hash = "sha256:120w1f4hmmj2gqqd3nhznmd12hvd3cnfmjmvnq8m0a1qqpx2w7fi";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+}
