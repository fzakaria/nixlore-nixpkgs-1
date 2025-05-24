From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turbovnc: remove zlib reference
Date: Sat, 24 May 2025 10:52:50 +0000
Message-ID: <410479.patch.05649cdfa5cd@nixpkgs.nixlore.dev>
In-Reply-To: <410479@nixpkgs.nixlore.dev>
References: <410479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410479/commits/05649cdfa5cdeb072fbcf92f892a00665a6fefe3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets picked up by refscan otherwise
---
 pkgs/tools/admin/turbovnc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 331b71dc25d5..16107caa1e0a 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     # `-DTVNC_ZLIBNG=0`, the above logic seems to imply that it looks
     # for normal zlib as well, and the `./configure` output prints
     #     -- zlib-ng disabled (TVNC_ZLIBNG = 0)
-    #     -- Found ZLIB: /nix/store/srby6wmvg7dp454pwb6qvaxdiri38sc1-zlib-1.3.1/lib/libz.so (found version "1.3.1")
+    #     -- Found ZLIB: /nix/store/<...>/lib/libz.so (found version "1.3.1")
     # so that seems to use normal `zlib`, even though it's not declared
     # as a dependency here (probably it's part of `stdenv`).
     # So for now, we use TruboVNC's in-tree `zlib-ng`.
