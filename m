From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/misc: call the tester `test` to be `callTest`-ed
Date: Sun, 12 May 2024 16:16:06 +0000
Message-ID: <311104.patch.b35ccb7fda28@nixpkgs.nixlore.dev>
In-Reply-To: <311104@nixpkgs.nixlore.dev>
References: <311104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311104/commits/b35ccb7fda289490130aa0372af05629174c2c11
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, this will destroy the release machinery to collect all the
systems.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/tests/misc.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
index aa9b9fbe29a5..83e0f46be3ec 100644
--- a/nixos/tests/misc.nix
+++ b/nixos/tests/misc.nix
@@ -9,7 +9,10 @@ let
   };
 
   testsForPackage = args: lib.recurseIntoAttrs {
-    miscFeatures = testMiscFeatures args;
+    # If the attribute is not named 'test'
+    # You will break all the universe on the release-*.nix side of things.
+    # `discoverTests` relies on `test` existence to perform a `callTest`.
+    test = testMiscFeatures args;
     passthru.override = args': testsForPackage (args // args');
   };
 
