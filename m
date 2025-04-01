From: "TessyJames28" <tessyjames28@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arandr: patch file
Date: Tue, 01 Apr 2025 16:11:32 +0000
Message-ID: <395218.patch.d5145b247cbd@nixpkgs.nixlore.dev>
In-Reply-To: <395218@nixpkgs.nixlore.dev>
References: <395218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395218/commits/d5145b247cbdfceeb6d55b81696f33b27a246524
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arandr/gzip-timestamp-fix.patch | 15 +++++++++++++++
 1 file changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ar/arandr/gzip-timestamp-fix.patch

diff --git a/pkgs/by-name/ar/arandr/gzip-timestamp-fix.patch b/pkgs/by-name/ar/arandr/gzip-timestamp-fix.patch
new file mode 100644
index 000000000000..7d214afb41f2
--- /dev/null
+++ b/pkgs/by-name/ar/arandr/gzip-timestamp-fix.patch
@@ -0,0 +1,15 @@
+--- setup.py	2025-04-01 11:24:54.530984662 +0000
++++ setup.py	2025-04-01 13:54:46.961341548 +0000
+ 
+@@ -111,9 +111,11 @@
+                 info('compressing man page to %s', gzfile)
+ 
+                 if not self.dry_run:
+-                    compressed = gzip.open(gzfile, 'w', 9)
+-                    compressed.write(manpage)
+-                    compressed.close()
++                    with open(gzfile, 'wb') as file:
++                        with gzip.GzipFile(fileobj=file, mode='wb', filename='', mtime=0, compresslevel=9) as compressed:
++                            compressed.write(manpage)
++                            compressed.close()
++                            file.close()
