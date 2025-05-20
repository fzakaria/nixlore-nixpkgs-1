From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.tusd: Fix network race condition
Date: Tue, 20 May 2025 10:23:26 +0000
Message-ID: <409019.patch.502cb8d79314@nixpkgs.nixlore.dev>
In-Reply-To: <409019@nixpkgs.nixlore.dev>
References: <409019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409019/commits/502cb8d7931460cdc4f6fd5e26f60ceea35835b2
X-GitHub-Login: Acconut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error:

    client # curl: (7) Failed to connect to server port 1080 after 8 ms: Could not connect to server
    client # [    5.621267] network-addresses-eth1-start[795]: adding address 192.168.1.1/24... done
---
 nixos/tests/tusd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/tusd/default.nix b/nixos/tests/tusd/default.nix
index 3ef7544dd22f..ec188dee56ca 100644
--- a/nixos/tests/tusd/default.nix
+++ b/nixos/tests/tusd/default.nix
@@ -43,6 +43,7 @@ in
     client.succeed("${pkgs.coreutils}/bin/truncate --size=100M file-100M.bin")
 
     # Upload it.
+    client.wait_for_unit("network.target")
     client.succeed("${./tus-curl-upload.sh} file-100M.bin http://server:${toString port}/files/")
 
     print("Upload succeeded")
