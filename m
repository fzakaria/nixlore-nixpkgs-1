From: "Jesse Y Lin" <jesseyounglin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibtool: init
Date: Sun, 07 Jan 2024 21:06:19 +0000
Message-ID: <279450.patch.c7b2d3b1a704@nixpkgs.nixlore.dev>
In-Reply-To: <279450@nixpkgs.nixlore.dev>
References: <279450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279450/commits/c7b2d3b1a704898fec88546c99f17176fea7ab04
X-GitHub-Login: jesseylin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibtool is simply libtool with "g" prefixed, because this is the
convention adopted in MacOS for distinguishing between GNU versions of
binaries/libraries and their equivalents shipped by Apple. Much software
for MacOS assumes that libtool can be found at `glibtool` so this is a
convenience wrapper for this case.
---
 pkgs/by-name/gl/glibtool/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)
 create mode 100644 pkgs/by-name/gl/glibtool/package.nix

diff --git a/pkgs/by-name/gl/glibtool/package.nix b/pkgs/by-name/gl/glibtool/package.nix
new file mode 100644
index 000000000000..286ba6dc95c2
--- /dev/null
+++ b/pkgs/by-name/gl/glibtool/package.nix
@@ -0,0 +1,7 @@
+{ libtool }:
+
+libtool.overrideAttrs {
+  pname = "glibtool";
+  meta.mainProgram = "glibtool";
+  configureFlags = [ "--program-prefix=g" ];
+}
