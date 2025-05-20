From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] fetchurl: use canonical mirrors for distros
Date: Tue, 20 May 2025 15:59:18 +0000
Message-ID: <409110.patch.10334030caf6@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110/commits/10334030caf6356a8a727b1c6cbedb65213e888d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Debian and OpenBSD mirrors are backed by the Fastly CDN; it looks
like Canonical operate the Ubuntu one directly, but we don’t fetch
many packages from it anyway.
---
 pkgs/build-support/fetchurl/mirrors.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/build-support/fetchurl/mirrors.nix b/pkgs/build-support/fetchurl/mirrors.nix
index 700e442e7d3c..164b1a914756 100644
--- a/pkgs/build-support/fetchurl/mirrors.nix
+++ b/pkgs/build-support/fetchurl/mirrors.nix
@@ -278,32 +278,21 @@
 
   # Debian
   debian = [
-    "https://httpredir.debian.org/debian/"
-    "https://ftp.debian.org/debian/"
-    "https://mirrors.edge.kernel.org/debian/"
-    "ftp://ftp.de.debian.org/debian/"
-    "ftp://ftp.fr.debian.org/debian/"
-    "ftp://ftp.nl.debian.org/debian/"
-    "ftp://ftp.ru.debian.org/debian/"
-    "http://archive.debian.org/debian-archive/debian/"
-    "ftp://ftp.funet.fi/pub/mirrors/ftp.debian.org/debian/"
+    "https://deb.debian.org/debian/"
+    # For old releases
+    "https://archive.debian.org/debian-archive/debian/"
   ];
 
   # Ubuntu
   ubuntu = [
-    "https://nl.archive.ubuntu.com/ubuntu/"
+    "https://archive.ubuntu.com/ubuntu/"
     "https://old-releases.ubuntu.com/ubuntu/"
-    "https://mirrors.edge.kernel.org/ubuntu/"
-    "http://de.archive.ubuntu.com/ubuntu/"
-    "http://archive.ubuntu.com/ubuntu/"
   ];
 
   # ... and other OSes in general
 
   # OpenBSD
   openbsd = [
-    "https://ftp.openbsd.org/pub/OpenBSD/"
-    "ftp://ftp.nluug.nl/pub/OpenBSD/"
-    "ftp://ftp-stud.fht-esslingen.de/pub/OpenBSD/"
+    "https://cdn.openbsd.org/pub/OpenBSD/"
   ];
 }
