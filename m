From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] deck: enable structuredAttrs
Date: Fri, 11 Dec 2026 20:39:09 +0000
Message-ID: <601020.patch.c419df77ce13@nixpkgs.nixlore.dev>
In-Reply-To: <601020@nixpkgs.nixlore.dev>
References: <601020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601020/commits/c419df77ce137843334e5f752b46352fe91213c1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203909.UVAzBfADJlCSupLsIa6WDplMi7gXK5KQxbrbGazFAoM@z>

---
 pkgs/by-name/de/deck/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index d07c43376197..9dc4d4bbd0a1 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -29,6 +29,7 @@ buildGoModule (finalAttrs: {
 
   proxyVendor = true; # darwin/linux hash mismatch
   vendorHash = "sha256-s+Myezmm1nvnmxX8cz4Uv5IAK3TVN+L+Yi9EF6bsps0=";
+  __structuredAttrs = true;
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \
