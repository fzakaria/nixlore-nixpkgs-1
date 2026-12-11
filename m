From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.jsonrpc-async: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:42 +0000
Message-ID: <601004.patch.eaea94f0c222@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/eaea94f0c2222e4fded19a5c0f2a84a6b2659452
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpc-async/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/jsonrpc-async/default.nix b/pkgs/development/python-modules/jsonrpc-async/default.nix
index 5752a80ca579..55259ebbe28a 100644
--- a/pkgs/development/python-modules/jsonrpc-async/default.nix
+++ b/pkgs/development/python-modules/jsonrpc-async/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage (finalAttrs: {
     jsonrpc-base
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-aiohttp
     pytestCheckHook
