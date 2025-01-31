From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.networking.networkd.bond: drop from channel blockers
Date: Fri, 31 Jan 2025 11:15:52 +0000
Message-ID: <378253.patch.6d8255d3024d@nixpkgs.nixlore.dev>
In-Reply-To: <378253@nixpkgs.nixlore.dev>
References: <378253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378253/commits/6d8255d3024d81726408bdc73013f95d2b3483d6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Hydra it often gets stuck and needs multiple restarts, e.g.:
https://hydra.nixos.org/build/287396829#tabs-buildsteps
https://hydra.nixos.org/build/287252282#tabs-buildsteps
I looked at some and the machine didn't look overloaded or something.

Unfortunately this test has no .meta.maintainers either...
---
 nixos/release-combined.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 3b1c85a44142..60ae091cb05c 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -149,7 +149,8 @@ rec {
         (onFullSupported "nixos.tests.networking.scripted.static")
         (onFullSupported "nixos.tests.networking.scripted.virtual")
         (onFullSupported "nixos.tests.networking.scripted.vlan")
-        (onFullSupported "nixos.tests.networking.networkd.bond")
+        # Fails often on Hydra, no maintainers.
+        #(onFullSupported "nixos.tests.networking.networkd.bond")
         (onFullSupported "nixos.tests.networking.networkd.bridge")
         (onFullSupported "nixos.tests.networking.networkd.dhcpOneIf")
         (onFullSupported "nixos.tests.networking.networkd.dhcpSimple")
