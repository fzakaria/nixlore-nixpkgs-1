From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/33] nixosTests.jool: fix service dependencies
Date: Mon, 22 Jan 2024 05:30:43 +0000
Message-ID: <282795.patch.ab7b0a02a601@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/ab7b0a02a60170847f6345579357beee62913134
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is literally netcat listening on a port on [::], this definitely
does not depend on network-online.
---
 nixos/tests/jool.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/jool.nix b/nixos/tests/jool.nix
index 417ef6dbfae1..858e8ef123e3 100644
--- a/nixos/tests/jool.nix
+++ b/nixos/tests/jool.nix
@@ -16,7 +16,6 @@ let
   webserver = ip: msg: {
     systemd.services.webserver = {
       description = "Mock webserver";
-      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       script = ''
         while true; do
