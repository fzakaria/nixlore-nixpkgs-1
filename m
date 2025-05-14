From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iana-etc: fix hash
Date: Wed, 14 May 2025 18:23:23 +0000
Message-ID: <407097.patch.0f544ad2a025@nixpkgs.nixlore.dev>
In-Reply-To: <407097@nixpkgs.nixlore.dev>
References: <407097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407097/commits/0f544ad2a0250794800e6512bc78baa4bc064c4e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the hash fails as:

    $ nix build --no-link -f. iana-etc
    error: hash mismatch in fixed-output derivation '/nix/store/i1i9gb7cprgxy0rd7x0wr7cwg2v4aly5-source.drv':
         specified: sha256-hsmXaMilyDG+JlDvvT8qfgcgk4dVBLil8j4cJzxdkak=
            got:    sha256-p+VTQMtuhMu64bPK86dRMA7qpk8PtlgI+/vAuiyljXw=
    error: 1 dependencies of derivation '/nix/store/778081bbjkbkcsik8gz3k8wzvw0rx2b9-iana-etc-20250505.drv' failed to build
---
 pkgs/by-name/ia/iana-etc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ia/iana-etc/package.nix b/pkgs/by-name/ia/iana-etc/package.nix
index 62922b2bcc0b..2576cfd9792f 100644
--- a/pkgs/by-name/ia/iana-etc/package.nix
+++ b/pkgs/by-name/ia/iana-etc/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchzip {
     url = "https://github.com/Mic92/iana-etc/releases/download/${version}/iana-etc-${version}.tar.gz";
-    sha256 = "sha256-hsmXaMilyDG+JlDvvT8qfgcgk4dVBLil8j4cJzxdkak=";
+    sha256 = "sha256-p+VTQMtuhMu64bPK86dRMA7qpk8PtlgI+/vAuiyljXw=";
   };
 
   installPhase = ''
