From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: fixup evaluation of tested job (firefox)
Date: Sun, 15 Oct 2023 06:21:39 +0000
Message-ID: <261161.patch.746e16f927c2@nixpkgs.nixlore.dev>
In-Reply-To: <261161@nixpkgs.nixlore.dev>
References: <261161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261161/commits/746e16f927c26c42d6ebb5ae9e8549204282ba76
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes 3b6389aa2f49e; I'm sorry for the mistake.
---
 nixos/release-combined.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9c46409312aa..6c5c98afa4d0 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -73,8 +73,9 @@ in rec {
         #  So let's depend just on the packages for now.
         #(onFullSupported "nixos.tests.firefox-esr")
         #(onFullSupported "nixos.tests.firefox")
-        (onFullSupported "nixpkgs.firefox-esr")
-        (onFullSupported "nixpkgs.firefox")
+        # Note: only -unwrapped variants have a Hydra job.
+        (onFullSupported "nixpkgs.firefox-esr-unwrapped")
+        (onFullSupported "nixpkgs.firefox-unwrapped")
 
         (onFullSupported "nixos.tests.firewall")
         (onFullSupported "nixos.tests.fontconfig-default-fonts")
