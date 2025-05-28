From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] libcollectdclient: Refactor: drop redundant inherit
Date: Wed, 28 May 2025 15:09:33 +0000
Message-ID: <411760.patch.3138024ae22b@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/3138024ae22b38436dfa71678ad94fa27a76dfbe
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This triggered a warning. Arguably setting the version to the
same value doesn't require a `src` override (suggestion of the
warning), but let's use this opportunity to just clean it up.
---
 pkgs/by-name/li/libcollectdclient/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/li/libcollectdclient/package.nix b/pkgs/by-name/li/libcollectdclient/package.nix
index ae8b2dc671fc..b9247629c574 100644
--- a/pkgs/by-name/li/libcollectdclient/package.nix
+++ b/pkgs/by-name/li/libcollectdclient/package.nix
@@ -2,7 +2,6 @@
 
 collectd.overrideAttrs (oldAttrs: {
   pname = "libcollectdclient";
-  inherit (collectd) version;
   buildInputs = [ ];
 
   configureFlags = (oldAttrs.configureFlags or [ ]) ++ [
