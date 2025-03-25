From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nettee: remove broken shell scripts
Date: Tue, 25 Mar 2025 22:17:02 +0000
Message-ID: <393218.patch.25feed0b26a8@nixpkgs.nixlore.dev>
In-Reply-To: <393218@nixpkgs.nixlore.dev>
References: <393218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393218/commits/25feed0b26a86fbffc181135b2ccef577066fd58
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nettee/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/nettee/package.nix b/pkgs/by-name/ne/nettee/package.nix
index 949cf1bde017..5528cd19bc55 100644
--- a/pkgs/by-name/ne/nettee/package.nix
+++ b/pkgs/by-name/ne/nettee/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  # additional shell scripts require accudate (not in nixpkgs)
+  postInstall = ''
+    rm $out/bin/*.sh
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
