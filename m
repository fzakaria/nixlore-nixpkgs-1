From: "Steven Keuchel" <steven.keuchel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] expressvpn: fix build
Date: Tue, 05 Nov 2024 21:22:14 +0000
Message-ID: <353911.patch.509620877774@nixpkgs.nixlore.dev>
In-Reply-To: <353911@nixpkgs.nixlore.dev>
References: <353911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353911/commits/509620877774f4bd9f0306830398579b44c19ebb
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small regression of the buildFHSEnv updates in
https://github.com/NixOS/nixpkgs/pull/351928
---
 pkgs/applications/networking/expressvpn/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/expressvpn/default.nix b/pkgs/applications/networking/expressvpn/default.nix
index 5334fc01ffc4..b1b925075a7e 100644
--- a/pkgs/applications/networking/expressvpn/default.nix
+++ b/pkgs/applications/networking/expressvpn/default.nix
@@ -58,6 +58,7 @@ let
 
     # expressvpnd binary has hard-coded the path /sbin/sysctl hence below workaround.
     extraBuildCommands = ''
+      mkdir -p sbin
       chmod +w sbin
       ln -s ${sysctl}/bin/sysctl sbin/sysctl
     '';
