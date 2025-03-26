From: "TessyJames28" <tessyjames28@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kitty: ensure reproducibility by setting SOURCE_DATE_EPOCH
Date: Wed, 26 Mar 2025 13:38:02 +0000
Message-ID: <393392.patch.e5df6ea4d465@nixpkgs.nixlore.dev>
In-Reply-To: <393392@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392/commits/e5df6ea4d4652d76ff6ac81a486f447f2109028a
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/binutils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
index d45258fff303..1600f41c1ab0 100644
--- a/pkgs/os-specific/darwin/binutils/default.nix
+++ b/pkgs/os-specific/darwin/binutils/default.nix
@@ -61,6 +61,11 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ makeWrapper ];
 
+  postPatch = ''
+    # Fix timestamps to ensure reproducibility
+    export SOURCE_DATE_EPOCH=$(git log -1 --format=%ct)
+  '';
+
   buildCommand = ''
     mkdir -p $out/bin $out/include
 
