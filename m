From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pstoedit: remove LIBPNG_LDFLAGS substitution
Date: Fri, 09 May 2025 22:10:19 +0000
Message-ID: <405719.patch.e36885f3c771@nixpkgs.nixlore.dev>
In-Reply-To: <405719@nixpkgs.nixlore.dev>
References: <405719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405719/commits/e36885f3c771673c92ac76d52c8c895305459e1e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is no longer present in config/pstoedit.pc.in
---
 pkgs/by-name/ps/pstoedit/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ps/pstoedit/package.nix b/pkgs/by-name/ps/pstoedit/package.nix
index 6bf494702eb2..6b93fb4ec998 100644
--- a/pkgs/by-name/ps/pstoedit/package.nix
+++ b/pkgs/by-name/ps/pstoedit/package.nix
@@ -50,12 +50,6 @@ stdenv.mkDerivation rec {
       libiconv
     ];
 
-  # '@LIBPNG_LDFLAGS@' is no longer substituted by autoconf (the code is commented out)
-  # so we need to remove it from the pkg-config file as well
-  preConfigure = ''
-    substituteInPlace config/pstoedit.pc.in --replace '@LIBPNG_LDFLAGS@' ""
-  '';
-
   postInstall = ''
     wrapProgram $out/bin/pstoedit \
       --prefix PATH : ${lib.makeBinPath [ ghostscript ]}
