From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] atanks: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:33 +0000
Message-ID: <600992.patch.98b53c9e0e48@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/98b53c9e0e48b0ef2235086ff2dad212559c4ea9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atanks/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/at/atanks/package.nix b/pkgs/by-name/at/atanks/package.nix
index ecc89863e2c2..8922ea1b5e1e 100644
--- a/pkgs/by-name/at/atanks/package.nix
+++ b/pkgs/by-name/at/atanks/package.nix
@@ -14,6 +14,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-vGse/J/H52JPrR2DUtcuknvg+6IWC7Jbtri9bGNwv0M=";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'allegro-config' '${lib.getExe' allegro "allegro-config"}'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [ allegro ];
 
   makeFlags = [
