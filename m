From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/39] fix substitute of darwin commands
Date: Fri, 07 Jun 2024 04:06:58 +0000
Message-ID: <317900.patch.cc8f08bbda79@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/cc8f08bbda7972a9604a18acbdcabebd273d7ed9
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index bb9e5137c81e..e689f92d7e79 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -56,14 +56,12 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '' + lib.optionalString stdenv.isDarwin (''
     substituteInPlace base/Makefile \
-      --replace '$(shell sw_vers -productVersion)' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
+      --replace 'sw_vers' "${(builtins.toString darwin.DarwinTools) + "/bin/sw_vers" }"
     substituteInPlace base/Makefile \
-      --replace '$(shell xcrun --show-sdk-version)' "${(builtins.toString darwin.DarwinTools) + "/bin/xcrun" }"
+      --replace 'xcrun' "${(builtins.toString darwin.DarwinTools) + "/bin/xcrun" }"
   '');
 
 
-
-
   makeFlags = [
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin [
