From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/documentation: compress configuration.nix.5
Date: Sun, 22 Jun 2025 11:55:09 +0000
Message-ID: <418972.patch.97b9708f7680@nixpkgs.nixlore.dev>
In-Reply-To: <418972@nixpkgs.nixlore.dev>
References: <418972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418972/commits/97b9708f76807bdfdb476e1b707b42a0701ea9c7
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This saves a few MB of disk space (8.4 -> 1.2 MB).
---
 nixos/doc/manual/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 965653d0dd77..cd452d761b9c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -245,6 +245,7 @@ rec {
           --revision ${escapeShellArg revision} \
           ${optionsJSON}/${common.outputPath}/options.json \
           $out/share/man/man5/configuration.nix.5
+        compressManPages $out
       '';
 
 }
