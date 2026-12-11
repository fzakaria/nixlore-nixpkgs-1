From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] brutespray: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:32 +0000
Message-ID: <600999.patch.a998284d8d21@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/a998284d8d217704fc4dd145b74bfd1deed17ddf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brutespray/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/br/brutespray/package.nix b/pkgs/by-name/br/brutespray/package.nix
index 35e5cbbb1983..558618ae6099 100644
--- a/pkgs/by-name/br/brutespray/package.nix
+++ b/pkgs/by-name/br/brutespray/package.nix
@@ -31,6 +31,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Tool to do brute-forcing from Nmap output";
     homepage = "https://github.com/x90skysn3k/brutespray";
