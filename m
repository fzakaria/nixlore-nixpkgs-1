From: "ipoupaille" <36363815+ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cnijfilter_2_80: Fix build for gcc 14
Date: Sat, 21 Jun 2025 07:45:44 +0000
Message-ID: <418658.patch.334ad35f8109@nixpkgs.nixlore.dev>
In-Reply-To: <418658@nixpkgs.nixlore.dev>
References: <418658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418658/commits/334ad35f81097d93d51c7cede18446208c8fb4f5
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
index 85b02e6620df..7e1e9d160471 100644
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation {
     ghostscript
   ];
 
+  env.NIX_CFLAGS_COMPILE = " -std=gnu90";
+
   patches = [
     ./patches/missing-include.patch
     ./patches/libpng15.patch
