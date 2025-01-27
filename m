From: "jecaro" <jeancharles.quillet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.gi-ayatana-appindicator3: add dependency on libayatana-appindicator
Date: Mon, 27 Jan 2025 21:16:31 +0000
Message-ID: <377408.patch.f5049bccee80@nixpkgs.nixlore.dev>
In-Reply-To: <377408@nixpkgs.nixlore.dev>
References: <377408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377408/commits/f5049bccee803ca869f8c7f46ccb5b2a414b776d
X-GitHub-Login: jecaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 8b9e8e4fbe23..b2433a291396 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -347,6 +347,8 @@ self: super: builtins.intersectAttrs super {
   # Add necessary reference to gtk3 package
   gi-dbusmenugtk3 = addPkgconfigDepend pkgs.gtk3 super.gi-dbusmenugtk3;
 
+  gi-ayatana-appindicator3 = addPkgconfigDepend pkgs.libayatana-appindicator super.gi-ayatana-appindicator3;
+
   nix-serve-ng = (overrideCabal (old: {
     src = pkgs.fetchFromGitHub {
       repo = "nix-serve-ng";
