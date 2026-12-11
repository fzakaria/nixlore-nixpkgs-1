From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.renault-api: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:43 +0000
Message-ID: <601004.patch.a45209005ed2@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/a45209005ed2f25f83769fd866cd82cd891eba2e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/renault-api/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index 4676d8e5d87e..e1ec0511f678 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -54,6 +54,8 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiointercept
     pytest-asyncio
