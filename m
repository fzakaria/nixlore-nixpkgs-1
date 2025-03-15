From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: wrap with --inherit-argv0
Date: Sat, 15 Mar 2025 17:34:18 +0000
Message-ID: <390187.patch.6c12682c6d2e@nixpkgs.nixlore.dev>
In-Reply-To: <390187@nixpkgs.nixlore.dev>
References: <390187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390187/commits/6c12682c6d2e822dcabf3a016124de0a86214053
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kcminit_startup checks its own argv[0] to determine what mode to run in.

Fixes #390179.
---
 pkgs/kde/plasma/plasma-workspace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index a5b80f8ab351..b5a8b5d3657f 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -62,6 +62,8 @@ mkKdeDerivation {
     gpsd
   ];
 
+  qtWrapperArgs = [ "--inherit-argv0" ];
+
   # Hardcoded as QStrings, which are UTF-16 so Nix can't pick these up automatically
   postFixup = ''
     mkdir -p $out/nix-support
