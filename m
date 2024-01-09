From: "Daylin Morgan" <daylinmorgan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim: preserve dist alongside compiler source
Date: Tue, 09 Jan 2024 22:49:33 +0000
Message-ID: <279916.patch.1c36a0639998@nixpkgs.nixlore.dev>
In-Reply-To: <279916@nixpkgs.nixlore.dev>
References: <279916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279916/commits/1c36a06399988e0b6e7ed6fdc1ed16957267a59b
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/nim/default.nix b/pkgs/development/compilers/nim/default.nix
index 425eda585c27..b4405b7d25cf 100644
--- a/pkgs/development/compilers/nim/default.nix
+++ b/pkgs/development/compilers/nim/default.nix
@@ -147,7 +147,7 @@ in {
       ln -sf $out/nim/bin/nim $out/bin/nim
       ln -sf $out/nim/lib $out/lib
       ./install.sh $out
-      cp -a tools $out/nim/
+      cp -a tools dist $out/nim/
       runHook postInstall
     '';
 
