From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ebtks: fix build on darwin
Date: Sun, 21 Jan 2024 18:38:20 +0000
Message-ID: <282666.patch.1dfbb1e1f76a@nixpkgs.nixlore.dev>
In-Reply-To: <282666@nixpkgs.nixlore.dev>
References: <282666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282666/commits/1dfbb1e1f76acdb226cd55cd872148946bcc9454
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eb/ebtks/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/eb/ebtks/package.nix b/pkgs/by-name/eb/ebtks/package.nix
index 44daf2678d9b..b2ffa4bdc20f 100644
--- a/pkgs/by-name/eb/ebtks/package.nix
+++ b/pkgs/by-name/eb/ebtks/package.nix
@@ -15,6 +15,10 @@ stdenv.mkDerivation {
   postPatch = ''
     substituteInPlace templates/EBTKS/SimpleArray.h \
       --replace "#define FINITE(x) finite(x)" "#define FINITE(x) isfinite(x)"
+  ''
+  # error: ISO C++17 does not allow 'register' storage class specifier
+  + ''
+    find . -type f -exec sed -i -e 's/register //g' {} +
   '';
 
   nativeBuildInputs = [ cmake ];
