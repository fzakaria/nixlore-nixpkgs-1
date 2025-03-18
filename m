From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/rabbitmq: use amqpcat instead of rabbitmq-java-client
Date: Tue, 18 Mar 2025 22:25:53 +0000
Message-ID: <391100.patch.1e3bd24162bd@nixpkgs.nixlore.dev>
In-Reply-To: <391100@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100/commits/1e3bd24162bd1537c000a4336e908adfd78a1470
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rabbitmq-java-client no longer contains the PerfTest tool
---
 nixos/tests/rabbitmq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/rabbitmq.nix b/nixos/tests/rabbitmq.nix
index 52513b424bb4..cb6dba27a64c 100644
--- a/nixos/tests/rabbitmq.nix
+++ b/nixos/tests/rabbitmq.nix
@@ -56,7 +56,7 @@ import ./make-test-python.nix (
 
       # The password is the plaintext that was encrypted with rabbitmqctl encode above.
       machine.wait_until_succeeds(
-          '${pkgs.rabbitmq-java-client}/bin/PerfTest --time 10 --uri amqp://alice:dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw@localhost'
+          'echo Hello World | ${pkgs.lib.getExe pkgs.amqpcat} --producer --uri=amqp://alice:dJT8isYu6t0Xb6u56rPglSj1vK51SlNVlXfwsRxw@localhost --queue test'
       )
     '';
   }
