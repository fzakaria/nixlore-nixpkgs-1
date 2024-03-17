From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] mkPackage: Expose fixpoint root as .internals
Date: Sun, 17 Mar 2024 21:58:28 +0000
Message-ID: <296769.patch.5c529c6ef433@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/5c529c6ef433cd5f4ee6679698d202c4bbacb1af
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Giving no access at all would be really annoying for debugging.

Unlike `mkDerivation`, which makes no distinction between intentional
and internal package attributes, this gives a signal that when you're
using it, you are more likely to have to change your code at some point.
(besides keeping the public package attrs _relevant_)
---
 pkgs/build-support/package/make-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index 647389bea80a..81052f767578 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -85,6 +85,8 @@ let
             }
           );
 
+        internals = this;
+
         # TODO: Support legacy attrs like passthru?
         overrideAttrs =
           f:
