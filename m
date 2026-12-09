From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] rocmPackages.mscclpp: deprecate
Date: Wed, 09 Dec 2026 22:43:24 +0000
Message-ID: <600067.patch.90ce27f8a924@nixpkgs.nixlore.dev>
In-Reply-To: <600067@nixpkgs.nixlore.dev>
References: <600067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600067/commits/90ce27f8a924816b831bbb66b73bb340441597d4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/7/default.nix b/pkgs/development/rocm-modules/7/default.nix
index 6ef44a108b01..96a24835515d 100644
--- a/pkgs/development/rocm-modules/7/default.nix
+++ b/pkgs/development/rocm-modules/7/default.nix
@@ -113,7 +113,11 @@ let
 
       rocfft = self.callPackage ./rocfft { };
 
-      mscclpp = self.callPackage ./mscclpp { };
+      # Added 2026-12-11
+      mscclpp =
+        lib.warnOnInstantiate
+          "'rocmPackages.mscclpp' is deprecated and will be removed, rccl now builds its own vendored MSCCL++"
+          (self.callPackage ./mscclpp { });
 
       rccl = self.callPackage ./rccl { };
 
