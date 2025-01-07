From: "Varun Madiath" <github@madiathv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jesec-rtorrent: 0.9.8-r16 -> 0.9.8-r16-unstable-2023-07-21
Date: Tue, 07 Jan 2025 04:17:21 +0000
Message-ID: <371676.patch.92f191ab211b@nixpkgs.nixlore.dev>
In-Reply-To: <371676@nixpkgs.nixlore.dev>
References: <371676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371676/commits/92f191ab211baff832098c4949f286cf2ace0dba
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...void-stack-overflow-for-lockfile-buf.patch | 30 -------------------
 .../networking/p2p/jesec-rtorrent/default.nix | 10 ++-----
 .../p2p/jesec-rtorrent/libtorrent.nix         |  6 ++--
 3 files changed, 6 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/jesec-rtorrent/avoid-stack-overflow-for-lockfile-buf.patch

diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/avoid-stack-overflow-for-lockfile-buf.patch b/pkgs/applications/networking/p2p/jesec-rtorrent/avoid-stack-overflow-for-lockfile-buf.patch
deleted file mode 100644
index 2a20b157a2fc..000000000000
--- a/pkgs/applications/networking/p2p/jesec-rtorrent/avoid-stack-overflow-for-lockfile-buf.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From dd4a96073d4a60ca8fff55be6ea6b17018de96a8 Mon Sep 17 00:00:00 2001
-From: Varun Madiath <git@madiathv.com>
-Date: Wed, 19 Jul 2023 15:30:57 -0400
-Subject: [PATCH] utils: lockfile: avoid stack overflow for lockfile buffer
-
-Original patch by @cyphar was submitted to rakshasa/rtorrent at
-https://github.com/rakshasa/rtorrent/pull/1169.
-
-Observed the segfault on nixos-unstable.
----
- src/utils/lockfile.cc | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/src/utils/lockfile.cc b/src/utils/lockfile.cc
-index 76e4b8f..441f5c8 100644
---- a/src/utils/lockfile.cc
-+++ b/src/utils/lockfile.cc
-@@ -75,7 +75,8 @@ Lockfile::try_lock() {
-   int  pos = ::gethostname(buf, 255);
- 
-   if (pos == 0) {
--    ::snprintf(buf + std::strlen(buf), 255, ":+%i\n", ::getpid());
-+    ssize_t len = std::strlen(buf);
-+    ::snprintf(buf + len, 255 - len, ":+%i\n", ::getpid());
-     ssize_t __attribute__((unused)) result = ::write(fd, buf, std::strlen(buf));
-   }
- 
--- 
-2.41.0
-
diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
index 78f804fc6bce..c7f131b0e514 100644
--- a/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
+++ b/pkgs/applications/networking/p2p/jesec-rtorrent/default.nix
@@ -15,19 +15,15 @@
 
 stdenv.mkDerivation rec {
   pname = "jesec-rtorrent";
-  version = "0.9.8-r16";
+  version = "0.9.8-r16-unstable-2023-07-21";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "rtorrent";
-    rev = "v${version}";
-    hash = "sha256-i7c1jSawHshj1kaXl8tdpelIKU24okeg9K5/+ht6t2k=";
+    rev = "199e8f85244c8eb1c30163d51755570ad86139bb";
+    hash = "sha256-AWWOvvUNNOIbNiwY/uz55iKt8A0YuMsyWGjaLgKUOCY=";
   };
 
-  patches = [
-    ./avoid-stack-overflow-for-lockfile-buf.patch
-  ];
-
   passthru = {
     inherit libtorrent;
   };
diff --git a/pkgs/applications/networking/p2p/jesec-rtorrent/libtorrent.nix b/pkgs/applications/networking/p2p/jesec-rtorrent/libtorrent.nix
index 50d250e7efe3..fc123ef867fa 100644
--- a/pkgs/applications/networking/p2p/jesec-rtorrent/libtorrent.nix
+++ b/pkgs/applications/networking/p2p/jesec-rtorrent/libtorrent.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "jesec-libtorrent";
-  version = "0.13.8-r4";
+  version = "0.13.8-r4-unstable-2023-07-04";
 
   src = fetchFromGitHub {
     owner = "jesec";
     repo = "libtorrent";
-    rev = "v${version}";
-    hash = "sha256-jC/hgGSi2qy+ToZgdxl1PhASLYbUL0O8trX0th2v5H0=";
+    rev = "35d844d4d78a671f8840fe6ae973ebb39a0e8f34";
+    hash = "sha256-H2oUW9iC2pIUSmP9j0U4RfzO1uiIEWVmeZAfF3Ca48k=";
   };
 
   nativeBuildInputs = [
