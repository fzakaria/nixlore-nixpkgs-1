From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manta: fix build
Date: Tue, 12 Nov 2024 06:45:08 +0000
Message-ID: <355360.patch.44604face4a0@nixpkgs.nixlore.dev>
In-Reply-To: <355360@nixpkgs.nixlore.dev>
References: <355360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355360/commits/44604face4a01084f1bd17e3852e0accb2377fbe
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manta/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/manta/package.nix b/pkgs/by-name/ma/manta/package.nix
index 1f46e0141da3..c2b3b5ff542d 100644
--- a/pkgs/by-name/ma/manta/package.nix
+++ b/pkgs/by-name/ma/manta/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
     PYTHONPATH=$out/lib/python/pyflow:$PYTHONPATH python -c 'import pyflowTaskWrapper; import pyflow'
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=array-bounds";
+
   meta = with lib; {
     description = "Structural variant caller";
     license = licenses.gpl3;
