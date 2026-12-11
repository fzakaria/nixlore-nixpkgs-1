From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] seaweedfs-volume: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:38 +0000
Message-ID: <601001.patch.014f5812fa60@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/014f5812fa603fcd158e53c1366f419a1d1a1474
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-volume/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-volume/package.nix b/pkgs/by-name/se/seaweedfs-volume/package.nix
index fedc7e1d5ef3..84c4143b4a88 100644
--- a/pkgs/by-name/se/seaweedfs-volume/package.nix
+++ b/pkgs/by-name/se/seaweedfs-volume/package.nix
@@ -27,6 +27,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
