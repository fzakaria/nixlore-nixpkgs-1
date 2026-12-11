From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mealie: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:19:40 +0000
Message-ID: <601003.patch.b203d63c0245@nixpkgs.nixlore.dev>
In-Reply-To: <601003@nixpkgs.nixlore.dev>
References: <601003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601003/commits/b203d63c024540d700472d9bab34431a204c8c94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 848a8450e3b3..554eff50c867 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -165,6 +165,8 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
     finalAttrs.passthru.frontend
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with pythonpkgs; [
     freezegun
     httpx2
