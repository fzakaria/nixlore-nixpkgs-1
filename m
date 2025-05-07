From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd: mark broken on darwin
Date: Wed, 07 May 2025 15:18:00 +0000
Message-ID: <404951.patch.b4c542231ff2@nixpkgs.nixlore.dev>
In-Reply-To: <404951@nixpkgs.nixlore.dev>
References: <404951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404951/commits/b4c542231ff2bb4b3a37d0477b35f2332a90e1d1
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openocd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openocd/package.nix b/pkgs/by-name/op/openocd/package.nix
index 618b998eefcb..f7d326599f7d 100644
--- a/pkgs/by-name/op/openocd/package.nix
+++ b/pkgs/by-name/op/openocd/package.nix
@@ -97,5 +97,6 @@ stdenv.mkDerivation rec {
       prusnak
     ];
     platforms = platforms.unix ++ platforms.windows;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
