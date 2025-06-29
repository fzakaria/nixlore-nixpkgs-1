From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cryptsetup: enable parallel building
Date: Sun, 29 Jun 2025 05:40:09 +0000
Message-ID: <420925.patch.47d115f5808e@nixpkgs.nixlore.dev>
In-Reply-To: <420925@nixpkgs.nixlore.dev>
References: <420925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420925/commits/47d115f5808ed64a1f84516d02b80527a8a9243f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cryptsetup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
index c02a79dd7a23..49087c07ec7b 100644
--- a/pkgs/by-name/cr/cryptsetup/package.nix
+++ b/pkgs/by-name/cr/cryptsetup/package.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation rec {
     popt
   ] ++ lib.optional (!withInternalArgon2) libargon2;
 
+  enableParallelBuilding = true;
+
   # The test [7] header backup in compat-test fails with a mysterious
   # "out of memory" error, even though tons of memory is available.
   # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
