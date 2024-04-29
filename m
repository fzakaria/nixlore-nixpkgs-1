From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mautrix-meta: add defaults for messenger
Date: Mon, 29 Apr 2024 17:40:45 +0000
Message-ID: <307803.patch.0e4c40bac618@nixpkgs.nixlore.dev>
In-Reply-To: <307803@nixpkgs.nixlore.dev>
References: <307803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307803/commits/0e4c40bac6182e9bb28b98503f811bd14253b6c6
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/matrix/mautrix-meta.nix  | 20 +++++++++++++++++++
 nixos/tests/matrix/mautrix-meta-postgres.nix  |  3 ++-
 nixos/tests/matrix/mautrix-meta-sqlite.nix    |  4 +++-
 3 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
index a622fe8bce8b..05e0f72f7d37 100644
--- a/nixos/modules/services/matrix/mautrix-meta.nix
+++ b/nixos/modules/services/matrix/mautrix-meta.nix
@@ -555,6 +555,26 @@ in {
             };
           };
         };
+        messenger = {
+          settings = {
+            meta.mode = mkDefault "messenger";
+
+            bridge = {
+              username_template = mkDefault "messenger_{{.}}";
+              management_room_text.welcome = "Hello, I'm an Messenger bridge bot.";
+            };
+
+            appservice = {
+              id = mkDefault "messenger";
+              port = mkDefault 29322;
+              bot = {
+                username = mkDefault "messengerbot";
+                displayname = mkDefault "Messenger bridge bot";
+                avatar = mkDefault "mxc://maunium.net/ygtkteZsXnGJLJHRchUwYWak";
+              };
+            };
+          };
+        };
       };
     }
   ];
diff --git a/nixos/tests/matrix/mautrix-meta-postgres.nix b/nixos/tests/matrix/mautrix-meta-postgres.nix
index c9a45788afaf..93f7fc65568a 100644
--- a/nixos/tests/matrix/mautrix-meta-postgres.nix
+++ b/nixos/tests/matrix/mautrix-meta-postgres.nix
@@ -92,6 +92,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
             };
 
             bridge.permissions."@${userName}:server" = "user";
+            bridgemanagement_room_text.welcome = "Hello, I'm an mautrix bridge bot.";
           };
         };
 
@@ -138,7 +139,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
                   assert isinstance(response, RoomInviteResponse)
 
                   callback = functools.partial(
-                      message_callback, matrix, "Hello, I'm an Instagram bridge bot."
+                      message_callback, matrix, "Hello, I'm an mautrix bridge bot."
                   )
                   matrix.add_event_callback(callback, RoomMessageNotice)
 
diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
index b5e580620049..b96aa8c4dbb3 100644
--- a/nixos/tests/matrix/mautrix-meta-sqlite.nix
+++ b/nixos/tests/matrix/mautrix-meta-sqlite.nix
@@ -57,6 +57,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
             };
 
             bridge.permissions."@${username}:server" = "user";
+            bridgemanagement_room_text.welcome = "Hello, I'm an mautrix bridge bot.";
           };
         };
 
@@ -76,6 +77,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
             };
 
             bridge.permissions."@${username}:server" = "user";
+            bridgemanagement_room_text.welcome = "Hello, I'm an mautrix bridge bot.";
           };
         };
 
@@ -150,7 +152,7 @@ import ../make-test-python.nix ({ pkgs, ... }:
                   assert isinstance(response, RoomInviteResponse)
 
                   callback = functools.partial(
-                      message_callback, matrix, "Hello, I'm an Instagram bridge bot."
+                      message_callback, matrix, "Hello, I'm an mautrix bridge bot."
                   )
                   matrix.add_event_callback(callback, RoomMessageNotice)
 
