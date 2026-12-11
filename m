From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.uploadserver: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:20:44 +0000
Message-ID: <601004.patch.dd22ff85cdda@nixpkgs.nixlore.dev>
In-Reply-To: <601004@nixpkgs.nixlore.dev>
References: <601004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601004/commits/dd22ff85cdda38e298f32904d5b49f682fca73c0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uploadserver/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uploadserver/default.nix b/pkgs/development/python-modules/uploadserver/default.nix
index c74917220245..63648440b1db 100644
--- a/pkgs/development/python-modules/uploadserver/default.nix
+++ b/pkgs/development/python-modules/uploadserver/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytestCheckHook
     urllib3
