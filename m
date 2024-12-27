From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpb: fix build with gcc-14
Date: Fri, 27 Dec 2024 13:02:49 +0000
Message-ID: <368537.patch.0efb6fabcdab@nixpkgs.nixlore.dev>
In-Reply-To: <368537@nixpkgs.nixlore.dev>
References: <368537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368537/commits/0efb6fabcdab02708a2c9ec0cd4046f2c6fab345
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mp/mpb/package.nix b/pkgs/by-name/mp/mpb/package.nix
index e6eaedf90bcd..4f57896e6ec9 100644
--- a/pkgs/by-name/mp/mpb/package.nix
+++ b/pkgs/by-name/mp/mpb/package.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation rec {
     perl
   ];
 
+  # Required for build with gcc-14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
+
   enableParallelBuilding = true;
 
   configureFlags = [
