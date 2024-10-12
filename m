From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/58] release-lib: add exception to build olm on hydra
Date: Sat, 12 Oct 2024 17:24:23 +0000
Message-ID: <348119.patch.c74fe2f1abc4@nixpkgs.nixlore.dev>
In-Reply-To: <348119@nixpkgs.nixlore.dev>
References: <348119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348119/commits/c74fe2f1abc45de96d6beb6a1c33d21584b8aca0
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Olm was marked as vulnerable in e4767b47.

The issue, however, is controversial and the practical ability to
exploit its vulnerabilities has not been demostrated: ultimately the
users are invited to decide for themselves.

Given that, hydra should still build and distribute the packages
depending on olm to avoid expensive builds in the event the users
decide it's acceptable to continue using these packages.
---
 pkgs/top-level/release.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 0f5974d83cb8..bf69d13c98f1 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -31,6 +31,11 @@
 , nixpkgsArgs ? { config = {
     allowUnfree = false;
     inHydra = true;
+    # Exceptional unsafe packages that we still build and distribute,
+    # so users choosing to allow don't have to rebuild them every time.
+    permittedInsecurePackages = [
+      "olm-3.2.16" # see PR #347899
+    ];
   }; }
 
   # This flag, if set to true, will inhibit the use of `mapTestOn`
