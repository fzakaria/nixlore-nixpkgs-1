From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] seaweedfs-worker: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:39 +0000
Message-ID: <601001.patch.e08be4c9db72@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/e08be4c9db72ea7eb14b80253ddaa64a6e6295a9
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seaweedfs-worker/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/se/seaweedfs-worker/package.nix b/pkgs/by-name/se/seaweedfs-worker/package.nix
index 5c2d383730cf..00172d4bcdf0 100644
--- a/pkgs/by-name/se/seaweedfs-worker/package.nix
+++ b/pkgs/by-name/se/seaweedfs-worker/package.nix
@@ -29,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     inherit (seaweedfs.meta) homepage license maintainers;
 
