From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsixel: fix CVE-2021-45340
Date: Thu, 09 Jan 2025 08:28:21 +0000
Message-ID: <372312.patch.7004da4cc01b@nixpkgs.nixlore.dev>
In-Reply-To: <372312@nixpkgs.nixlore.dev>
References: <372312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372312/commits/7004da4cc01b8cc48db54435399816e0a7b92d29
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #160670
---
 pkgs/by-name/li/libsixel/fix-CVE-2021-45340.patch | 12 ++++++++++++
 pkgs/by-name/li/libsixel/package.nix              |  7 ++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libsixel/fix-CVE-2021-45340.patch

diff --git a/pkgs/by-name/li/libsixel/fix-CVE-2021-45340.patch b/pkgs/by-name/li/libsixel/fix-CVE-2021-45340.patch
new file mode 100644
index 000000000000..33e075700bb5
--- /dev/null
+++ b/pkgs/by-name/li/libsixel/fix-CVE-2021-45340.patch
@@ -0,0 +1,12 @@
+diff --git a/src/stb_image.h b/src/stb_image.h
+index f12c30b..526281c 100644
+--- a/src/stb_image.h
++++ b/src/stb_image.h
+@@ -1534,6 +1534,7 @@ static unsigned char *stbi__convert_format(unsigned char *data, int img_n, int r
+    int i,j;
+    unsigned char *good;
+ 
++   if (data == NULL) return data;
+    if (req_comp == img_n) return data;
+    STBI_ASSERT(req_comp >= 1 && req_comp <= 4);
+ 
diff --git a/pkgs/by-name/li/libsixel/package.nix b/pkgs/by-name/li/libsixel/package.nix
index 3add0a77716d..d9407b25e7d8 100644
--- a/pkgs/by-name/li/libsixel/package.nix
+++ b/pkgs/by-name/li/libsixel/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation rec {
     sha256 = "1nny4295ipy4ajcxmmh04c796hcds0y7z7rv3qd17mj70y8j0r2d";
   };
 
+  patches = [
+    # https://github.com/NixOS/nixpkgs/issues/160670
+    ./fix-CVE-2021-45340.patch
+  ];
+
   buildInputs = [
     gdk-pixbuf
     gd
@@ -43,7 +48,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "SIXEL library for console graphics, and converter programs";
     homepage = "https://github.com/libsixel/libsixel";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ hzeller ];
     license = licenses.mit;
     platforms = platforms.unix;
   };
