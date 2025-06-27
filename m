From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wavpack: clean up obsolete copy
Date: Fri, 27 Jun 2025 10:37:11 +0000
Message-ID: <420493.patch.a23150d3080d@nixpkgs.nixlore.dev>
In-Reply-To: <420493@nixpkgs.nixlore.dev>
References: <420493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420493/commits/a23150d3080dd9676c2b2f9a79aade0edf128e18
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that autoreconf runs autopoint, this is done for us automatically.
---
 pkgs/by-name/wa/wavpack/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/wa/wavpack/package.nix b/pkgs/by-name/wa/wavpack/package.nix
index c47bab9d6a56..9546be7a2bf0 100644
--- a/pkgs/by-name/wa/wavpack/package.nix
+++ b/pkgs/by-name/wa/wavpack/package.nix
@@ -19,9 +19,6 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ libiconv ];
 
-  # autogen.sh:9
-  preAutoreconf = "cp ${gettext}/share/gettext/config.rpath .";
-
   src = fetchFromGitHub {
     owner = "dbry";
     repo = "WavPack";
