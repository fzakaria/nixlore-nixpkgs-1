From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: mark as broken
Date: Thu, 12 Jun 2025 15:51:11 +0000
Message-ID: <416179.patch.3141a8e0ea8c@nixpkgs.nixlore.dev>
In-Reply-To: <416179@nixpkgs.nixlore.dev>
References: <416179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416179/commits/3141a8e0ea8c426b6a62cee132832229320184f2
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Newer versions including relevant security fixes need newer Go versions
to compile. These will not reach release-24.11 anymore (I confirmed with
the staging team), so better mark teleport broken here. Users can
upgrade to 25.05 or just pull teleport from there as intermediate.
---
 pkgs/servers/teleport/generic.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 137ecee66483..ca572d0e86b3 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -265,5 +265,8 @@ buildGoModule rec {
     broken =
       stdenv.hostPlatform.parsed.cpu.bits < 64
       || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+    knownVulnerabilities = [
+      "Security fixes need a newer Go version in the toolchain, which will not be available in 24.11."
+    ];
   };
 }
