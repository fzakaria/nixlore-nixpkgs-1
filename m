From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rabbitmq-server: use the latest compatible Erlang version
Date: Sun, 24 Nov 2024 09:25:17 +0000
Message-ID: <358653.patch.ec7e61744071@nixpkgs.nixlore.dev>
In-Reply-To: <358653@nixpkgs.nixlore.dev>
References: <358653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358653/commits/ec7e61744071273adc8f3c6bcfe1c56c9320b9bd
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 38982497a655..ffccc8a2dcf2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12177,8 +12177,9 @@ with pkgs;
 
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
-  rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server {
-    erlang = erlang_26;
+  rabbitmq-server = callPackage ../servers/amqp/rabbitmq-server rec {
+    erlang = erlang_27;
+    elixir = pkgs.elixir.override { inherit erlang; };
   };
 
   radicale2 = callPackage ../servers/radicale/2.x.nix { };
