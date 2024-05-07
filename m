From: "Gooxey" <dennis.tiderko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/antennas: removed WorkingDirectory setting
Date: Tue, 07 May 2024 18:53:28 +0000
Message-ID: <309909.patch.fa4cd635d606@nixpkgs.nixlore.dev>
In-Reply-To: <309909@nixpkgs.nixlore.dev>
References: <309909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309909/commits/fa4cd635d606608a23af272afaeb8976d4388a0a
X-GitHub-Login: dtiderko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Antennas could not start because the specifed directory did not exist
---
 nixos/modules/services/networking/antennas.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/antennas.nix b/nixos/modules/services/networking/antennas.nix
index ef98af22f20f..a37df953fc92 100644
--- a/nixos/modules/services/networking/antennas.nix
+++ b/nixos/modules/services/networking/antennas.nix
@@ -50,10 +50,7 @@ in
       };
 
       serviceConfig = {
-         ExecStart = "${pkgs.antennas}/bin/antennas";
-
-        # Antennas expects all resources like html and config to be relative to it's working directory
-        WorkingDirectory = "${pkgs.antennas}/libexec/antennas/deps/antennas/";
+        ExecStart = "${pkgs.antennas}/bin/antennas";
 
         # Hardening
         CapabilityBoundingSet = [ "" ];
