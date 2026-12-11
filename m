From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gpodder: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:19:38 +0000
Message-ID: <601003.patch.41dbce1c9b7c@nixpkgs.nixlore.dev>
In-Reply-To: <601003@nixpkgs.nixlore.dev>
References: <601003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601003/commits/41dbce1c9b7c863177c75aee1c8a47c2c5f53b8b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpodder/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index 9e492163ed0a..e2cfa85cfeb1 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -50,6 +50,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     adwaita-icon-theme
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python3Packages; [
     minimock
     pytest
