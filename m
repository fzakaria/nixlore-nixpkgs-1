From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] wkhtmltopdf: throw on unsupported systems
Date: Fri, 27 Jun 2025 06:18:00 +0000
Message-ID: <420442.patch.5af573cc81d9@nixpkgs.nixlore.dev>
In-Reply-To: <420442@nixpkgs.nixlore.dev>
References: <420442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420442/commits/5af573cc81d977daffa9ca6ba2e1761256e6e562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wk/wkhtmltopdf/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
index 67c5d26ef8ef..24ecddd3dc9a 100644
--- a/pkgs/by-name/wk/wkhtmltopdf/package.nix
+++ b/pkgs/by-name/wk/wkhtmltopdf/package.nix
@@ -124,5 +124,7 @@ stdenv.mkDerivation (
     };
   }
   // lib.optionalAttrs (stdenv.hostPlatform.isDarwin) darwinAttrs
-  // lib.optionalAttrs (stdenv.hostPlatform.isLinux) linuxAttrs.${stdenv.system}
+  //
+    lib.optionalAttrs (stdenv.hostPlatform.isLinux)
+      linuxAttrs.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")
 )
