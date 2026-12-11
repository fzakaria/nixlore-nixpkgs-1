From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.aioautomower: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:40 +0000
Message-ID: <601004.patch.df2e20bb5b7d@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/df2e20bb5b7da1757d8393194ad54201e12720a9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioautomower/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aioautomower/default.nix b/pkgs/development/python-modules/aioautomower/default.nix
index a873915510c8..b712eb35832d 100644
--- a/pkgs/development/python-modules/aioautomower/default.nix
+++ b/pkgs/development/python-modules/aioautomower/default.nix
@@ -47,6 +47,8 @@ buildPythonPackage (finalAttrs: {
     tzlocal
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     aiointercept
     aioresponses
