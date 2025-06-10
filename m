From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mimalloc: set MI_NO_OPT_ARCH
Date: Tue, 10 Jun 2025 12:55:46 +0000
Message-ID: <415567.patch.e8b51416199e@nixpkgs.nixlore.dev>
In-Reply-To: <415567@nixpkgs.nixlore.dev>
References: <415567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415567/commits/e8b51416199ef4eaa9b32a05038c16abce858e36
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimalloc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 1c7f1e12eb43..665852767b72 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -36,6 +36,9 @@ stdenv.mkDerivation rec {
   ];
   cmakeFlags = [
     "-DMI_INSTALL_TOPLEVEL=ON"
+    # MI_OPT_ARCH is inaccurate (e.g. it assumes aarch64 == armv8.1-a).
+    # Nixpkgs's native platform configuration does a better job.
+    (lib.cmakeBool "MI_NO_OPT_ARCH" true)
   ]
   ++ lib.optionals secureBuild [ "-DMI_SECURE=ON" ]
   ++ lib.optionals stdenv.hostPlatform.isStatic [ "-DMI_BUILD_SHARED=OFF" ]
