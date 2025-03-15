From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: wrap with --inherit-argv0
Date: Sat, 15 Mar 2025 17:50:54 +0000
Message-ID: <390193.patch.8a4fe18736d3@nixpkgs.nixlore.dev>
In-Reply-To: <390193@nixpkgs.nixlore.dev>
References: <390193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390193/commits/8a4fe18736d36ba8648d6f096496a7072604119c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kcminit_startup checks its own argv[0] to determine what mode to run in.

Fixes #390179.

(cherry picked from commit 6c12682c6d2e822dcabf3a016124de0a86214053)
---
 pkgs/kde/plasma/plasma-workspace/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 6225f7c3b77c..bb6cbb088044 100644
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
