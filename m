From: "Quinn Dougherty" <quinnd@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.vcfloat: fix
Date: Wed, 01 Nov 2023 20:04:09 +0000
Message-ID: <264881.patch.dac10e92f4c6@nixpkgs.nixlore.dev>
In-Reply-To: <264881@nixpkgs.nixlore.dev>
References: <264881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264881/commits/dac10e92f4c6b646efdceca1b235d6e4932bff33
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/vcfloat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/coq-modules/vcfloat/default.nix b/pkgs/development/coq-modules/vcfloat/default.nix
index d5837812ae88..5d1805c2573f 100644
--- a/pkgs/development/coq-modules/vcfloat/default.nix
+++ b/pkgs/development/coq-modules/vcfloat/default.nix
@@ -4,6 +4,10 @@ with lib; mkCoqDerivation {
   pname = "vcfloat";
   owner = "VeriNum";
   inherit version;
+  sourceRoot = "source/vcfloat";
+  postPatch = ''
+    coq_makefile -o Makefile -f _CoqProject *.v
+  '';
   defaultVersion = with versions; switch coq.coq-version [
     { case = range "8.16" "8.17"; out = "2.1.1"; }
   ] null;
