From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] josh: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:35 +0000
Message-ID: <601001.patch.a85cef4fe381@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/a85cef4fe38152d6838ad6fdcdbdd394abd9b797
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/josh/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jo/josh/package.nix b/pkgs/by-name/jo/josh/package.nix
index 26d14edc877a..ddc0003436e7 100644
--- a/pkgs/by-name/jo/josh/package.nix
+++ b/pkgs/by-name/jo/josh/package.nix
@@ -39,6 +39,8 @@ rustPlatform.buildRustPackage {
     aws-lc
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     cacert
     git
