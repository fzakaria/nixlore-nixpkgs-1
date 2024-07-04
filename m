From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qubes-core-vchan-xen: mark broken
Date: Thu, 04 Jul 2024 22:39:32 +0000
Message-ID: <324693.patch.af205ce47a43@nixpkgs.nixlore.dev>
In-Reply-To: <324693@nixpkgs.nixlore.dev>
References: <324693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324693/commits/af205ce47a439b0965aae9ba153a21a8b76137e8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In function 'libvchan__check_domain_alive':
  error: unknown type name 'xc_dominfo_t'; did you mean 'xc_meminfo_t'?
  error: implicit declaration of function 'xc_domain_getinfo'; did you mean 'xc_domain_getvnuma'? [-Werror=implicit-function-declaration]
  error: request for member 'domid' in something not a structure or union
  error: request for member 'dying' in something not a structure or union

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
Reviewed-by: Joachim Ernst <mail-maintainer@0x4A6F.dev>
---
 pkgs/applications/qubes/qubes-core-vchan-xen/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
index 21b80fcf51dd..7def14890300 100644
--- a/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
+++ b/pkgs/applications/qubes/qubes-core-vchan-xen/default.nix
@@ -28,8 +28,9 @@ stdenv.mkDerivation rec {
     description = "Libraries required for the higher-level Qubes daemons and tools";
     homepage = "https://qubes-os.org";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ _0x4A6F ];
+    maintainers = [ ];
     platforms = platforms.linux;
+    broken = true;
   };
 
 }
