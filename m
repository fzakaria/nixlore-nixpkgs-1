From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tdb: fix pkgsLLVM build
Date: Sun, 12 Jan 2025 19:01:39 +0000
Message-ID: <373264.patch.4df7ac1244cd@nixpkgs.nixlore.dev>
In-Reply-To: <373264@nixpkgs.nixlore.dev>
References: <373264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373264/commits/4df7ac1244cd76f2eb15893ec0429c9c2163e4d1
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/td/tdb/package.nix b/pkgs/by-name/td/tdb/package.nix
index 3cf8aabc948e..634bfe193765 100644
--- a/pkgs/by-name/td/tdb/package.nix
+++ b/pkgs/by-name/td/tdb/package.nix
@@ -61,6 +61,9 @@ stdenv.mkDerivation rec {
   # module, which works correctly in all cases.
   PYTHON_CONFIG = "/invalid";
 
+  # https://reviews.llvm.org/D135402
+  NIX_LDFLAGS = lib.optional stdenv.cc.isClang "--undefined-version";
+
   meta = with lib; {
     description = "Trivial database";
     longDescription = ''
