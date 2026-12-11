From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] pat: allow local networking on darwin
Date: Fri, 11 Dec 2026 20:17:40 +0000
Message-ID: <600999.patch.d8e752a1d88f@nixpkgs.nixlore.dev>
In-Reply-To: <600999@nixpkgs.nixlore.dev>
References: <600999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600999/commits/d8e752a1d88f480f6985e4b4ba3a758864673014
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pa/pat/package.nix b/pkgs/by-name/pa/pat/package.nix
index 761629045753..00b282056620 100644
--- a/pkgs/by-name/pa/pat/package.nix
+++ b/pkgs/by-name/pa/pat/package.nix
@@ -37,6 +37,8 @@ buildGoModule (finalAttrs: {
     installManPage man/pat-configure.1 man/pat.1
   '';
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Cross-platform Winlink client written in Go";
     homepage = "https://getpat.io/";
