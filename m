From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.checkdmarc: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:41 +0000
Message-ID: <601004.patch.fd7dd393dffb@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/fd7dd393dffb006fc754d2226ac7dd747892836e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/checkdmarc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/checkdmarc/default.nix b/pkgs/development/python-modules/checkdmarc/default.nix
index 524f926c6efa..d7c6777da367 100644
--- a/pkgs/development/python-modules/checkdmarc/default.nix
+++ b/pkgs/development/python-modules/checkdmarc/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ dnspython.optional-dependencies.doh;
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     httpx
     pytestCheckHook
