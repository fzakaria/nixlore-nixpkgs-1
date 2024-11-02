From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcpucycles: hacky build fix
Date: Sat, 02 Nov 2024 14:06:09 +0000
Message-ID: <353131.patch.1e84a7fb95ba@nixpkgs.nixlore.dev>
In-Reply-To: <353131@nixpkgs.nixlore.dev>
References: <353131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353131/commits/1e84a7fb95ba8770aca373efd95d1dc87ceef432
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `env` gets inherited from a derivation using structured attrs, i.e.
it also contains `NIX_HARDENING_ENABLE`. If this is not set,
`stdenv.mkDerivation` will set `NIX_HARDENING_ENABLE` right into the
derivation causing the evaluation to fail since there's now an overlap
between with `env`:

    error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
     - NIX_HARDENING_ENABLE: in `env`: "bindnow format pic relro stackprotector strictoverflow zerocallusedregs"; in derivation arguments: [
     "bindnow"
     "format"
     "pic"
     "relro"
     "stackprotector"
     "strictoverflow"
     "zerocallusedregs"
    ]
---
 pkgs/by-name/li/libcpucycles/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libcpucycles/package.nix b/pkgs/by-name/li/libcpucycles/package.nix
index 84292201640b..e12975286eab 100644
--- a/pkgs/by-name/li/libcpucycles/package.nix
+++ b/pkgs/by-name/li/libcpucycles/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ python3 ];
 
-  inherit (librandombytes) hardeningDisable configurePlatforms env;
+  inherit (librandombytes) hardeningDisable configurePlatforms env __structuredAttrs;
 
   preFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
     install_name_tool -id "$out/lib/libcpucycles.1.dylib" "$out/lib/libcpucycles.1.dylib"
