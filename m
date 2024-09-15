From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cntb: fix darwin
Date: Sun, 15 Sep 2024 10:23:41 +0000
Message-ID: <342036.patch.e1973e0aa244@nixpkgs.nixlore.dev>
In-Reply-To: <342036@nixpkgs.nixlore.dev>
References: <342036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342036/commits/e1973e0aa2443f25c4421a6c7647e37250672f25
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cn/cntb/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cn/cntb/package.nix b/pkgs/by-name/cn/cntb/package.nix
index c54695abf703..75efd4e0727c 100644
--- a/pkgs/by-name/cn/cntb/package.nix
+++ b/pkgs/by-name/cn/cntb/package.nix
@@ -9,7 +9,13 @@
     owner = "contabo";
     repo = "cntb";
     rev = "v${version}";
-    hash = "sha256-clDIrZdvEy4oO0ZvqDNLJbr4Ij8D5dcyZPxey6zLV6Q=";
+    hash = "sha256-5JOO9tWMjy81wSB9Vq/gBYZ0xfrhES0dm/cTqXP8HiI";
+    # docs contains two files with the same name but different cases,
+    # this leads to a different hash on case insensitive filesystems (e.g. darwin)
+    # https://github.com/contabo/cntb/issues/34
+    postFetch = ''
+      rm -rf $out/openapi/docs
+    '';
   };
 
   subPackages = [ "." ];
