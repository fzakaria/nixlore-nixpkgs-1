From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.cosmic-autologin-noxwayland: init
Date: Sun, 06 Apr 2025 08:00:32 +0000
Message-ID: <396506.patch.ac6a19ffbb2c@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506/commits/ac6a19ffbb2c86528ad181d65d39d7be8c33cd4c
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ee78b2177dcc..d6ae0fd54243 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -356,6 +356,12 @@ in
     _module.args.enableAutologin = false;
     _module.args.enableXWayland = false;
   };
+  cosmic-autologin-noxwayland = runTest {
+    imports = [ ./cosmic.nix ];
+    _module.args.testName = "cosmic-autologin-noxwayland";
+    _module.args.enableAutologin = true;
+    _module.args.enableXWayland = false;
+  };
   coturn = handleTest ./coturn.nix { };
   couchdb = handleTest ./couchdb.nix { };
   crabfit = handleTest ./crabfit.nix { };
