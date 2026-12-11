From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] icloudpd: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:19:39 +0000
Message-ID: <601003.patch.7b4052036fd6@nixpkgs.nixlore.dev>
In-Reply-To: <601003@nixpkgs.nixlore.dev>
References: <601003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601003/commits/7b4052036fd62f2c5f4ad6325d82b1f889735e2b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icloudpd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ic/icloudpd/package.nix b/pkgs/by-name/ic/icloudpd/package.nix
index b1cf539bbe89..0589d29ef6aa 100644
--- a/pkgs/by-name/ic/icloudpd/package.nix
+++ b/pkgs/by-name/ic/icloudpd/package.nix
@@ -42,6 +42,8 @@ python314Packages.buildPythonApplication (finalAttrs: {
 
   build-system = with python314Packages; [ setuptools ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = with python314Packages; [
     freezegun
     mock
