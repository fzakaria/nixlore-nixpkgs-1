From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] release-cuda: disable deprecated aliases
Date: Thu, 13 Mar 2025 03:19:40 +0000
Message-ID: <389421.patch.a4c2c08e018e@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/a4c2c08e018ec9080b246629fc6ea9a04b1e571c
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using primary/canonical names for packages makes it easier to keep track
of stuff. Additionally, this stops the recursion into cudaPackages* from
including fake "aliases" for old (unsupported) cuda versions.
---
 pkgs/top-level/release-cuda.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index 0bb260e07418..ee6ca16c6dd3 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -42,6 +42,9 @@ in
       inherit allowUnfreePredicate;
       "${variant}Support" = true;
       inHydra = true;
+
+      # Don't evaluate duplicate and/or deprecated attributes
+      allowAliases = false;
     };
 
     __allowFileset = false;
