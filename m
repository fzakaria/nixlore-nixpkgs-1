From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-lts: unbreak unit tests by downgrading go to 1.23
Date: Sat, 15 Mar 2025 15:19:53 +0000
Message-ID: <390163.patch.8e698c3f15a1@nixpkgs.nixlore.dev>
In-Reply-To: <390163@nixpkgs.nixlore.dev>
References: <390163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390163/commits/8e698c3f15a17e8a25ea42de9a75220b6f6d2824
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
fatal error: concurrent map read and map write

goroutine 229 [running]:
internal/runtime/maps.fatal({0x23758ef?, 0xc0025c4221?})
        /nix/store/cfjhl0kn7xc65466pha9fkrvigw3g72n-go-1.24.1/share/go/src/runtime/panic.go:1058 +0x18
~~~

https://hydra.nixos.org/build/291813807
---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8027a21d6b80..f8a5b3cc6ae5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1189,7 +1189,9 @@ with pkgs;
 
   datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
 
-  forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
+  forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix {
+    buildGoModule = buildGo123Module;
+  };
 
   gfold = callPackage ../applications/version-management/gfold { };
 
