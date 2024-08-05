From: "corite" <me@corite.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qcal: don't use deprecated substituteInPlace option
Date: Mon, 05 Aug 2024 14:14:45 +0000
Message-ID: <332496.patch.0d043a291818@nixpkgs.nixlore.dev>
In-Reply-To: <332496@nixpkgs.nixlore.dev>
References: <332496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332496/commits/0d043a2918181b38433884e1bd30ef15858c4c6d
X-GitHub-Login: corite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/qcal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/qcal/default.nix b/pkgs/tools/networking/qcal/default.nix
index 60335e5fd7f6..12543a42dacb 100644
--- a/pkgs/tools/networking/qcal/default.nix
+++ b/pkgs/tools/networking/qcal/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
   # to that config file in the nix store
   preBuild = ''
     substituteInPlace helpers.go \
-      --replace " config-sample.json " " $out/share/qcal/config-sample.json "
+      --replace-fail " config-sample.json " " $out/share/qcal/config-sample.json "
   '';
 
   postInstall = ''
