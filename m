From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pop-wallpapers: refactor Makefile handling
Date: Mon, 23 Jun 2025 01:45:48 +0000
Message-ID: <419142.patch.a108dbc79f20@nixpkgs.nixlore.dev>
In-Reply-To: <419142@nixpkgs.nixlore.dev>
References: <419142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419142/commits/a108dbc79f209aac0e39203cdca1b17f1ee0a398
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-wallpapers/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/po/pop-wallpapers/package.nix b/pkgs/by-name/po/pop-wallpapers/package.nix
index 68dec91ce5e7..86006fd80d92 100644
--- a/pkgs/by-name/po/pop-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-wallpapers/package.nix
@@ -17,10 +17,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-JST5Rt4Ec1lRu62PUt98S2G1vKthAyOSpyCpuCnkGmw=";
   };
 
+  # 1. Future-proofs calls to imagemagick's convert feature
+  # 2. Replace hard-coded /usr path to build-system `datadir`
+  postPatch = ''
+    substituteInPlace Makefile \
+        --replace-fail "convert" "magick" \
+        --replace-fail "/usr/share" "\$(datadir)"
+  '';
+
   nativeBuildInputs = [ imagemagick ];
 
   makeFlags = [ "prefix=$(out)" ];
 
+  enableParallelBuilding = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
