From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixosTests.redlib: test settings mechanic
Date: Tue, 01 Oct 2024 14:47:10 +0000
Message-ID: <345715.patch.0f77709e0f82@nixpkgs.nixlore.dev>
In-Reply-To: <345715@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715/commits/0f77709e0f82f88e5735a2d81b86740742fce3ef
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redlib.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
index f6806ea8ec85..c3a948c43795 100644
--- a/nixos/tests/redlib.nix
+++ b/nixos/tests/redlib.nix
@@ -13,6 +13,10 @@ import ./make-test-python.nix (
         enable = true;
         # Test CAP_NET_BIND_SERVICE
         port = 80;
+
+        settings = {
+          REDLIB_DEFAULT_USE_HLS = true;
+        };
       };
     };
 
@@ -21,6 +25,7 @@ import ./make-test-python.nix (
       machine.wait_for_open_port(80)
       # Query a page that does not require Internet access
       machine.succeed("curl --fail http://localhost:80/settings")
+      machine.succeed("curl --fail http://localhost:80/info | grep '<tr><td>Use HLS</td><td>on</td></tr>'")
     '';
   }
 )
