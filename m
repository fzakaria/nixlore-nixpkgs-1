From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftrace: remove llvm version patch
Date: Wed, 22 Jan 2025 08:41:19 +0000
Message-ID: <375768.patch.ebc8a16302bc@nixpkgs.nixlore.dev>
In-Reply-To: <375768@nixpkgs.nixlore.dev>
References: <375768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375768/commits/ebc8a16302bc0cfdadb9594d9d42248fb6553e1d
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftrace/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/bp/bpftrace/package.nix b/pkgs/by-name/bp/bpftrace/package.nix
index 9fa9faa0a658..4e648e80b5cb 100644
--- a/pkgs/by-name/bp/bpftrace/package.nix
+++ b/pkgs/by-name/bp/bpftrace/package.nix
@@ -58,10 +58,6 @@ stdenv.mkDerivation rec {
     "-DSYSTEM_INCLUDE_PATHS=${glibc.dev}/include"
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt --replace "set(MAX_LLVM_MAJOR 18)" "set(MAX_LLVM_MAJOR 19)"
-  '';
-
   # Pull BPF scripts into $PATH (next to their bcc program equivalents), but do
   # not move them to keep `${pkgs.bpftrace}/share/bpftrace/tools/...` working.
   postInstall = ''
