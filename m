From: "Jeremy Stucki" <dev@jeremystucki.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zug: fix build on darwin
Date: Sat, 23 Nov 2024 14:25:59 +0000
Message-ID: <358449.patch.2f13bdaade15@nixpkgs.nixlore.dev>
In-Reply-To: <358449@nixpkgs.nixlore.dev>
References: <358449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358449/commits/2f13bdaade15a0663c7ce9bc66601e561eaf8a74
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bazel configuration file `BUILD` conflicts with the build folder
that should be created. Its fine to just remove it since we are not
using bazel to build this package.

(cherry picked from commit 81e3acd7c4780ec8853ba9a119fcb21ad42b6a07)
---
 pkgs/by-name/zu/zug/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
index 0c03178b3504..509545c1ffa9 100644
--- a/pkgs/by-name/zu/zug/package.nix
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-Dzug_BUILD_EXAMPLES=OFF"
   ];
+  preConfigure = ''
+    rm BUILD
+  '';
   meta = with lib; {
     homepage    = "https://github.com/arximboldi/zug";
     description = "library for functional interactive c++ programs";
