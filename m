From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] StormLib: mark broken for darwin
Date: Sun, 21 Jan 2024 16:35:41 +0000
Message-ID: <282636.patch.e1891ba8075a@nixpkgs.nixlore.dev>
In-Reply-To: <282636@nixpkgs.nixlore.dev>
References: <282636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282636/commits/e1891ba8075af107602a1c9e5a53801c703cfb2b
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking issue: https://github.com/NixOS/nixpkgs/issues/282634

error: call to undeclared function 'LibTomMalloc'
---
 pkgs/development/libraries/StormLib/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/StormLib/default.nix b/pkgs/development/libraries/StormLib/default.nix
index bc247e956235..fab355f45790 100644
--- a/pkgs/development/libraries/StormLib/default.nix
+++ b/pkgs/development/libraries/StormLib/default.nix
@@ -31,5 +31,12 @@ stdenv.mkDerivation rec {
     description = "An open-source project that can work with Blizzard MPQ archives";
     platforms = platforms.all;
     maintainers = with maintainers; [ aanderse karolchmist ];
+    # Broken for Darwin at 2024-01-21
+    # error: call to undeclared function 'LibTomMalloc'
+    # Log files:
+    #   aarch64-darwin: https://hydra.nixos.org/build/246503818/nixlog/1
+    #   x86_64-darwin: https://hydra.nixos.org/build/246485173/nixlog/1
+    # Tracking issue: https://github.com/NixOS/nixpkgs/issues/282634
+    broken = true;
   };
 }
