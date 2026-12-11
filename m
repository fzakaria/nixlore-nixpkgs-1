From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] seaweedfs-vector: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:37 +0000
Message-ID: <601001.patch.ba872b518a4e@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/ba872b518a4efeb9108600872592081d89f6bf0e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-vector/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-vector/package.nix b/pkgs/by-name/se/seaweedfs-vector/package.nix
index 0d78aa648624..ca450dbdad8c 100644
--- a/pkgs/by-name/se/seaweedfs-vector/package.nix
+++ b/pkgs/by-name/se/seaweedfs-vector/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
