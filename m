From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cartography: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:19:37 +0000
Message-ID: <601003.patch.ec5ca3e715d1@nixpkgs.nixlore.dev>
In-Reply-To: <601003@nixpkgs.nixlore.dev>
References: <601003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601003/commits/ec5ca3e715d1132d66a86e04d87ed947c300b635
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartography/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cartography/package.nix b/pkgs/by-name/ca/cartography/package.nix
index 926a3e90cf18..c1d1810efc50 100644
--- a/pkgs/by-name/ca/cartography/package.nix
+++ b/pkgs/by-name/ca/cartography/package.nix
@@ -98,6 +98,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
   #   neo4j-rust = [ neo4j-rust-ext ];
   # };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     moto
     pytest-asyncio
