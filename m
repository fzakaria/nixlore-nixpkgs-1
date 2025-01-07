From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rabbitmq-server: Allow local networking on Darwin
Date: Tue, 07 Jan 2025 18:03:34 +0000
Message-ID: <371871.patch.2bf89d383cbd@nixpkgs.nixlore.dev>
In-Reply-To: <371871@nixpkgs.nixlore.dev>
References: <371871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371871/commits/2bf89d383cbdc6bba91b34e7ef73e66e2954c1e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to allow the installCheckPhase to work on Darwin with
the sandbox on.

(cherry picked from commit 836e2c3afdecb91acd0f036d3fd436f1cc16502c)
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 7bd05c978507..2153e492dd59 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -127,6 +127,9 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  # Needed for the check in installCheckPhase
+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = {
     vm-test = nixosTests.rabbitmq;
   };
