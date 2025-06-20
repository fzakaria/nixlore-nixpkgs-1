From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csdp: fix pkgsStatic build
Date: Fri, 20 Jun 2025 21:38:10 +0000
Message-ID: <418551.patch.b1aea57b15e3@nixpkgs.nixlore.dev>
In-Reply-To: <418551@nixpkgs.nixlore.dev>
References: <418551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418551/commits/b1aea57b15e3ddebd9f1cd9aa6fa576058554515
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csdp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cs/csdp/package.nix b/pkgs/by-name/cs/csdp/package.nix
index 305e98e851a6..f858bb526114 100644
--- a/pkgs/by-name/cs/csdp/package.nix
+++ b/pkgs/by-name/cs/csdp/package.nix
@@ -24,6 +24,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace Makefile --replace /usr/local/bin $out/bin
+    substituteInPlace lib/Makefile \
+      --replace-fail 'ar cr' '${stdenv.cc.targetPrefix}ar cr'
   '';
 
   preInstall = ''
