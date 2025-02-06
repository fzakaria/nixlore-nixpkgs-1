From: "ruro" <ruro.ruro@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] release-cuda: disable deprecated aliases
Date: Thu, 06 Feb 2025 06:37:34 +0000
Message-ID: <379768.patch.8027d0b28bbe@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768/commits/8027d0b28bbee429af069029cf11c1b7428f21b4
X-GitHub-Login: ruro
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
