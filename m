From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgsLinux: set crossSystem instead of localSystem
Date: Thu, 06 Jun 2024 05:28:59 +0000
Message-ID: <317651.patch.f58717bb0b6a@nixpkgs.nixlore.dev>
In-Reply-To: <317651@nixpkgs.nixlore.dev>
References: <317651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317651/commits/f58717bb0b6a86c0a8685dbf096649a6bffbcccf
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the doc implies, we should be using crossSystem to build *for* the
Linux platform natively instead of hoping that the system has a remote
builder or substituer with the right set of packages.

While this could be considered a breaking change, pkgsLinux attribute is
used exclusively for nixosTests and is a relatively new addition so
there shouldn’t be many external users that would be affected by this
change.
---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 087b43c3cb14..764f2b747afa 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -249,7 +249,7 @@ let
       if stdenv.hostPlatform.isLinux
       then self
       else nixpkgsFun {
-        localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
+        crossSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
       };
 
     # Extend the package set with zero or more overlays. This preserves
