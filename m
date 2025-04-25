From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keyutils: fix undefined reference in version script with llvm bintool
Date: Fri, 25 Apr 2025 19:31:01 +0000
Message-ID: <401855.patch.4c1c8c3a2d2b@nixpkgs.nixlore.dev>
In-Reply-To: <401855@nixpkgs.nixlore.dev>
References: <401855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401855/commits/4c1c8c3a2d2b36ff9bd7259f370c570630f4f600
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keyutils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ke/keyutils/package.nix b/pkgs/by-name/ke/keyutils/package.nix
index 5b1468bb4b57..ef23de4fa8cc 100644
--- a/pkgs/by-name/ke/keyutils/package.nix
+++ b/pkgs/by-name/ke/keyutils/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.useLLVM) {
+    NIX_LDFLAGS = "--undefined-version";
+  };
+
   installFlags = [
     "ETCDIR=$(out)/etc"
     "BINDIR=$(out)/bin"
