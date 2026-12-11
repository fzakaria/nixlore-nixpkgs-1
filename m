From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sacrifice: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:23:54 +0000
Message-ID: <601010.patch.d820ea6933e4@nixpkgs.nixlore.dev>
In-Reply-To: <601010@nixpkgs.nixlore.dev>
References: <601010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601010/commits/d820ea6933e46b06081b880dc12e7a321515a65a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sacrifice/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/sacrifice/package.nix b/pkgs/by-name/sa/sacrifice/package.nix
index 08284533a678..0fc90728cf1e 100644
--- a/pkgs/by-name/sa/sacrifice/package.nix
+++ b/pkgs/by-name/sa/sacrifice/package.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation {
     sha256 = "10bvpq63kmszy1habydwncm0j1dgvam0fkrmvkgbkvf804dcjp6g";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     boost
     hepmc2
@@ -41,6 +44,7 @@ stdenv.mkDerivation {
   configureFlags = [
     "--with-HepMC=${hepmc2}"
     "--with-pythia=${pythia}"
+    "--with-LHAPDF=${lhapdf}"
   ];
 
   postInstall =
