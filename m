From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] deck: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:09 +0000
Message-ID: <601020.patch.67baeb2556e3@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/67baeb2556e3a4ffe3cc1a265133e934c902b201
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index dedaa496e6fa..f0c76b5b8cef 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true; # darwin/linux hash mismatch
   vendorHash = "sha256-nt1vmEjHt+XFINcSGxyHgb7ljA9y26bqS1/ACWjBMEw=";
+  __structuredAttrs = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
