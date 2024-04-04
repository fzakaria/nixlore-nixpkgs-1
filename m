From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vala: avoid duplicating compiler args
Date: Thu, 04 Apr 2024 20:10:11 +0000
Message-ID: <301634.patch.29888723ba52@nixpkgs.nixlore.dev>
In-Reply-To: <301634@nixpkgs.nixlore.dev>
References: <301634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301634/commits/29888723ba52687bbf5e24e89a6f22e23632023e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See NixOS#301592
---
 pkgs/development/compilers/vala/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/vala/setup-hook.sh b/pkgs/development/compilers/vala/setup-hook.sh
index 53976e5cd0db..d92b5daec3fe 100644
--- a/pkgs/development/compilers/vala/setup-hook.sh
+++ b/pkgs/development/compilers/vala/setup-hook.sh
@@ -11,7 +11,7 @@ disable_incompabile_pointer_conversion_warning() {
     # Work around incompatible function pointer conversion errors with clang 16
     # by setting ``-Wno-incompatible-function-pointer-types` in an env hook.
     # See https://gitlab.gnome.org/GNOME/vala/-/issues/1413.
-    NIX_CFLAGS_COMPILE+=" -Wno-incompatible-function-pointer-types"
+    addFlagTo NIX_CFLAGS_COMPILE "-Wno-incompatible-function-pointer-types"
 }
 
 addEnvHooks "$hostOffset" disable_incompabile_pointer_conversion_warning
