From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] rbw: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:18:36 +0000
Message-ID: <601001.patch.8ba04d5bfa5d@nixpkgs.nixlore.dev>
In-Reply-To: <601001@nixpkgs.nixlore.dev>
References: <601001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601001/commits/8ba04d5bfa5df87fe72957b89d8c4dedf7cb0d45
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rb/rbw/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
index 8fadd26c3026..f39634a5aa74 100644
--- a/pkgs/by-name/rb/rbw/package.nix
+++ b/pkgs/by-name/rb/rbw/package.nix
@@ -72,6 +72,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace pass ${pass}/bin/pass
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Unofficial command line client for Bitwarden";
     homepage = "https://github.com/TimotheFCN/rbw-ng";
