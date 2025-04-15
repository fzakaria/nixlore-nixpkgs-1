From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theft: fix the static build
Date: Tue, 15 Apr 2025 18:54:54 +0000
Message-ID: <398944.patch.d6133526472e@nixpkgs.nixlore.dev>
In-Reply-To: <398944@nixpkgs.nixlore.dev>
References: <398944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398944/commits/d6133526472eb11a863eb6e679b104086ef291bf
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theft/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/th/theft/package.nix b/pkgs/by-name/th/theft/package.nix
index 97c56847006a..37ffd27e8391 100644
--- a/pkgs/by-name/th/theft/package.nix
+++ b/pkgs/by-name/th/theft/package.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
     sha256 = "1n2mkawfl2bpd4pwy3mdzxwlqjjvb5bdrr2x2gldlyqdwbk7qjhd";
   };
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "ar -rcs" "${stdenv.cc.targetPrefix}ar -rcs"
+  '';
+
   preConfigure = "patchShebangs ./scripts/mk_bits_lut";
 
   doCheck = true;
