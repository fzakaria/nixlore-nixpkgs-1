From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] magma: respect the global isStatic
Date: Mon, 27 Nov 2023 17:02:38 +0000
Message-ID: <270448.patch.cb1d60fa89d1@nixpkgs.nixlore.dev>
In-Reply-To: <270448@nixpkgs.nixlore.dev>
References: <270448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270448/commits/cb1d60fa89d16228ddcc83e8c8b78d7b69c6ef4e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1e33c8819f402536bc765a6246fe8b5dfae0afb7)
---
 pkgs/development/libraries/science/math/magma/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index 7052b684da93..1aaab46e1d1d 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -23,7 +23,7 @@
   # At least one back-end has to be enabled,
   # and we can't default to CUDA since it's unfree
 , rocmSupport ? !cudaSupport
-, static ? false
+, static ? stdenv.hostPlatform.isStatic
 , stdenv
 , symlinkJoin
 }:
