From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests.cosmic-autologin: init
Date: Sun, 06 Apr 2025 08:00:30 +0000
Message-ID: <396506.patch.355360dae1f0@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506/commits/355360dae1f09d8fecfc7a2c0e271d610061260b
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f355842d3bf2..a3f7e882d4af 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -344,6 +344,12 @@ in
     _module.args.enableAutologin = false;
     _module.args.enableXWayland = true;
   };
+  cosmic-autologin = runTest {
+    imports = [ ./cosmic.nix ];
+    _module.args.testName = "cosmic-autologin";
+    _module.args.enableAutologin = true;
+    _module.args.enableXWayland = true;
+  };
   coturn = handleTest ./coturn.nix { };
   couchdb = handleTest ./couchdb.nix { };
   crabfit = handleTest ./crabfit.nix { };
