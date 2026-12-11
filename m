From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.workos: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:45 +0000
Message-ID: <601004.patch.d372ce1ff6e3@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/d372ce1ff6e3426327abefd4e423c8c38fecb995
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/workos/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/workos/default.nix b/pkgs/development/python-modules/workos/default.nix
index 88ccb52bb463..cb323810e1e3 100644
--- a/pkgs/development/python-modules/workos/default.nix
+++ b/pkgs/development/python-modules/workos/default.nix
@@ -33,6 +33,8 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
