From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethercat: init at 1.6-alpha
Date: Mon, 25 Mar 2024 19:07:19 +0000
Message-ID: <298581.r1958569216@nixpkgs.nixlore.dev>
In-Reply-To: <298581@nixpkgs.nixlore.dev>
References: <298581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298581#pullrequestreview-1958569216
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- can use autoreconfHook which provides libtool, automake, and bootstrap script.
- license is gpl2Plus (there is an or later clause)
- changelog should point to the tag not master
- hash mismatch (looks like the [version changed](https://github.com/NixOS/nixpkgs/compare/9c013c7d686d532be4efa9b2d997854c8147cee9..c404a637b75c0e8d11d959d94d022ac140da1d3c) without updating the hash, and got the cached old version)

suggested diffs
```diff
diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 7ddf3bd7022d..3e65d5cda9cb 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -1,8 +1,6 @@
-{ autoconf
-, automake
+{ autoreconfHook
 , cmake
 , lib
-, libtool
 , pkg-config
 , stdenv
 , fetchFromGitLab
@@ -15,17 +13,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitLab {
     owner = "etherlab.org";
     repo = "ethercat";
-    rev = finalAttrs.version;
-    hash = "sha256-f6NGQVOP9mqb10b+KAFyVsM3fRRj0sL3FpyWsWMKYbM=";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-kzyA6h0rZFEROLcFZoU+2fIQ/Y0NwtdPuliKDbwkHrE=";
   };
 
   separateDebugInfo = true;
 
-  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
-
-  preConfigure = ''
-    bash ./bootstrap
-  '';
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   configureFlags = [
     "--enable-userlib=yes"
@@ -37,8 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "IgH EtherCAT Master for Linux";
     homepage = "https://etherlab.org/ethercat";
-    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/master/NEWS";
-    license = licenses.gpl2Only;
+    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/${finalAttrs.version}/NEWS";
+    license = licenses.gpl2Plus;
     maintainers = with maintainers; [ stv0g ];
     platforms = [ "x86_64-linux" ];
   };
```
