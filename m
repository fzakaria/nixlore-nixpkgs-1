From: "Illia Pshonkin" <sudokamikaze@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/victoriametrics: Update tests
Date: Sat, 04 Jan 2025 22:44:07 +0000
Message-ID: <370996.patch.84bdb18c1935@nixpkgs.nixlore.dev>
In-Reply-To: <370996@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996/commits/84bdb18c1935ee5dc9581a37b0107c3890f60217
X-GitHub-Login: Sudokamikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/victoriametrics/remote-write.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/victoriametrics/remote-write.nix b/nixos/tests/victoriametrics/remote-write.nix
index df486df0847b..b856ee1e07ef 100644
--- a/nixos/tests/victoriametrics/remote-write.nix
+++ b/nixos/tests/victoriametrics/remote-write.nix
@@ -31,10 +31,8 @@ import ../make-test-python.nix (
           networking.firewall.allowedTCPPorts = [ 8428 ];
           services.victoriametrics = {
             enable = true;
-            extraOptions = [
-              "-httpAuth.username=${username}"
-              "-httpAuth.password=file://${toString passwordFile}"
-            ];
+            basicAuthUsername = username;
+            basicAuthPasswordFile = toString passwordFile;
           };
         };
 
