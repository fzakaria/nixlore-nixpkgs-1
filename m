From: "Stzx" <silence.m@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: keep `$ORIGIN` in `RUNPATH`
Date: Sun, 12 May 2024 06:44:54 +0000
Message-ID: <311003.patch.e0103845e09a@nixpkgs.nixlore.dev>
In-Reply-To: <311003@nixpkgs.nixlore.dev>
References: <311003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311003/commits/e0103845e09a11ab5da1abda03f6bfa28b7cb6d0
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/artifacts/overrides/linux.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix b/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix
index bc6114415b90..a940de9360a9 100644
--- a/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix
+++ b/pkgs/development/compilers/flutter/artifacts/overrides/linux.nix
@@ -6,5 +6,8 @@
 }:
 
 {
+  # https://github.com/flutter/engine/pull/28525
+  appendRunpaths = "$ORIGIN";
+
   buildInputs = buildInputs ++ [ gtk3 ];
 }
