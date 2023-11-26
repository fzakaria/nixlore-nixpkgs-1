From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] mmdebstrap: remove folders created by h2ph in output
Date: Sun, 26 Nov 2023 10:24:15 +0000
Message-ID: <270095.patch.78eba46122b0@nixpkgs.nixlore.dev>
In-Reply-To: <270095@nixpkgs.nixlore.dev>
References: <270095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270095/commits/78eba46122b083cbd723f38ab892854115398528
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmdebstrap/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmdebstrap/package.nix b/pkgs/by-name/mm/mmdebstrap/package.nix
index 35845f305853..bda4d9290d34 100644
--- a/pkgs/by-name/mm/mmdebstrap/package.nix
+++ b/pkgs/by-name/mm/mmdebstrap/package.nix
@@ -103,9 +103,10 @@ stdenv.mkDerivation (finalAttrs: {
     do
       h2ph -d $out ${glibc.dev}/include/$h
       mkdir -p $out/include/$(dirname $h)
-      mv $out${glibc.dev}/include/''${h%.h}.ph $out/include/$(dirname $h)
+      mv $out/${glibc.dev}/include/''${h%.h}.ph $out/include/$(dirname $h)
     done
     mv $out/_h2ph_pre.ph $out/include/
+    rm -rf $out/${glibc.dev}
 
     runHook postInstall
   '';
