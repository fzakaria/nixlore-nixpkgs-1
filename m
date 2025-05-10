From: "langsjo" <roylangsjo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uucp: patch code for GCC 14 compilation
Date: Sat, 10 May 2025 11:03:57 +0000
Message-ID: <405863.patch.7f1aeb031755@nixpkgs.nixlore.dev>
In-Reply-To: <405863@nixpkgs.nixlore.dev>
References: <405863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405863/commits/7f1aeb03175593fbfb5356357a5f580fbf7659dd
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original code uses `size_t` for two variables that hold the sizes of
structs, but the function they get passed to requires pointer to
`socklen_t`, which is type `unsigned int *`. As far as I can tell, using
`socklen_t` has been the standard for at least a couple decades. Stricter
GCC 14 rules made this code not compile
---
 pkgs/by-name/uu/uucp/package.nix     |  4 ++++
 pkgs/by-name/uu/uucp/socklen_t.patch | 26 ++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/uu/uucp/socklen_t.patch

diff --git a/pkgs/by-name/uu/uucp/package.nix b/pkgs/by-name/uu/uucp/package.nix
index f94b84b646d6..c32f40589ad9 100644
--- a/pkgs/by-name/uu/uucp/package.nix
+++ b/pkgs/by-name/uu/uucp/package.nix
@@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '(void) exit (0)' '(void) (0)'
   '';
 
+  patches = [
+    ./socklen_t.patch
+  ];
+
   # Regenerate `configure`; the checked in version was generated in 2002 and
   # contains snippets like `main(){return(0);}` that modern compilers dislike.
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/uu/uucp/socklen_t.patch b/pkgs/by-name/uu/uucp/socklen_t.patch
new file mode 100644
index 000000000000..3c8f1c0f6fa4
--- /dev/null
+++ b/pkgs/by-name/uu/uucp/socklen_t.patch
@@ -0,0 +1,26 @@
+diff --git a/unix/portnm.c b/unix/portnm.c
+index 9eda4ab..019337c 100644
+--- a/unix/portnm.c
++++ b/unix/portnm.c
+@@ -32,7 +32,7 @@ zsysdep_port_name (ftcp_port)
+ 
+ #if HAVE_TCP
+   {
+-    size_t clen;
++    socklen_t clen;
+     struct sockaddr s;
+ 
+     clen = sizeof (struct sockaddr);
+diff --git a/unix/tcp.c b/unix/tcp.c
+index 1bbcec7..af52cab 100644
+--- a/unix/tcp.c
++++ b/unix/tcp.c
+@@ -395,7 +395,7 @@ ftcp_open (qconn, ibaud, fwait, fuser)
+   while (! FGOT_SIGNAL ())
+     {
+       sockaddr_storage speer;
+-      size_t clen;
++      socklen_t clen;
+       int onew;
+       pid_t ipid;
+ 
