From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq-server: fix management agent crash when calling ps on macOS
Date: Tue, 19 Nov 2024 17:24:34 +0000
Message-ID: <357337.patch.2174b6acb905@nixpkgs.nixlore.dev>
In-Reply-To: <357337@nixpkgs.nixlore.dev>
References: <357337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357337/commits/2174b6acb9055ad30b7dfb9eef52128f507a55a9
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built with procps in the runtime path, the
rabbitmq_management_agent repeatedly crashes trying to call `ps -o
rss=`. It errors out with: `rss: requires entitlement`.

This PR uses the built-in ps on macOS instead. I imagine it's
signed with the correct entitlements.
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 383ab5af129f..6b220efca66b 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -33,12 +33,14 @@ let
       erlang
       getconf # for getting memory limits
       socat
-      procps
       gnused
       coreutils # used by helper scripts
     ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ]
-  ); # for systemd unit activation check
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      procps # the built-in macOS version has extra entitlements to read rss
+      systemd # for systemd unit activation check
+    ]
+  );
 in
 
 stdenv.mkDerivation rec {
