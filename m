From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: fix build with musl libc
Date: Tue, 24 Oct 2023 13:58:40 +0000
Message-ID: <263147.patch.672a74277ab3@nixpkgs.nixlore.dev>
In-Reply-To: <263147@nixpkgs.nixlore.dev>
References: <263147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263147/commits/672a74277ab34b152cd53987d202d922e0f9ec3a
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/qnzi64i0hccghn024klcax1nd31s578f-musl-1.2.3-dev/include/sys/cdefs.h:1:2:
error: #warning usage of non-standard #include <sys/cdefs.h> is deprecated
[8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wcpp-Werror=cpp8;;]
    1 | #warning usage of non-standard #include <sys/cdefs.h> is deprecated
      |  ^~~~~~~

Disable preprocessor warnings when building with musl.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/servers/http/nginx/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
index ac521f59634f..bf2d471ab96d 100644
--- a/pkgs/servers/http/nginx/generic.nix
+++ b/pkgs/servers/http/nginx/generic.nix
@@ -130,7 +130,7 @@ stdenv.mkDerivation {
     "-Wno-error=deprecated-declarations"
     "-Wno-error=gnu-folding-constant"
     "-Wno-error=unused-but-set-variable"
-  ]);
+  ] ++ lib.optional stdenv.hostPlatform.isMusl "-Wno-cpp");
 
   configurePlatforms = [];
 
