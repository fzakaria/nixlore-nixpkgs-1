From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: Clear cache directory before start
Date: Mon, 26 Aug 2024 18:05:54 +0000
Message-ID: <337520.patch.d594ccbfd3b6@nixpkgs.nixlore.dev>
In-Reply-To: <337520@nixpkgs.nixlore.dev>
References: <337520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337520/commits/d594ccbfd3b63e485b6cc32088ad8b8ee898e7e1
X-GitHub-Login: fleaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate can't handle old files in the cache directory and then behaves
strange. The official setup guide also starts every time with a clean
cache directory.
---
 nixos/modules/services/video/frigate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index 5fa67b5ca264..945bee284c9d 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -412,6 +412,7 @@ in
         intel-gpu-tools
       ];
       serviceConfig = {
+        ExecStartPre = "-rm /var/cache/frigate/*.mp4";
         ExecStart = "${cfg.package.python.interpreter} -m frigate";
         Restart = "on-failure";
 
