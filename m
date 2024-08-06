From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] wiki-js: unpack into `source`
Date: Tue, 06 Aug 2024 07:03:54 +0000
Message-ID: <332648.patch.3dc2d9597203@nixpkgs.nixlore.dev>
In-Reply-To: <332648@nixpkgs.nixlore.dev>
References: <332648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332648/commits/3dc2d959720359f2e61254d237dc1e8ede3d883f
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We effectively copy everything into `$out` (but this isn't using
`buildCommand` to allow applying custom patches). However, this had the
effect that `env-vars` was also copied into `$out` retaining a reference
to the source tarball.

Removing that reduces the closure size from 765.5M to 388.8M, i.e. by
about 50.7%.
---
 pkgs/servers/web-apps/wiki-js/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
index 23d96bc39ef7..362230da8dd2 100644
--- a/pkgs/servers/web-apps/wiki-js/default.nix
+++ b/pkgs/servers/web-apps/wiki-js/default.nix
@@ -9,6 +9,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-beP9k1msJjg9IQbU/CmzTodjMvUnWrLYcw0EleR1OJk=";
   };
 
+  # Unpack the tarball into a subdir. All the contents are copied into `$out`.
+  # Unpacking into the parent directory would also copy `env-vars` into `$out`
+  # in the `installPhase` which ultimately means that the package retains
+  # references to build tools and the tarball.
+  preUnpack = ''
+    mkdir source
+    cd source
+  '';
+
   sourceRoot = ".";
 
   dontBuild = true;
