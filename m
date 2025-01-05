From: "Palmer Cox" <p@lmercox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rabbitmq-server: Allow local networking on Darwin
Date: Sun, 05 Jan 2025 03:01:11 +0000
Message-ID: <371045.patch.836e2c3afdec@nixpkgs.nixlore.dev>
In-Reply-To: <371045@nixpkgs.nixlore.dev>
References: <371045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371045/commits/836e2c3afdecb91acd0f036d3fd436f1cc16502c
X-GitHub-Login: DaGenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required to allow the installCheckPhase to work on Darwin with
the sandbox on.
---
 pkgs/by-name/ra/rabbitmq-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index 6add0b23bf8a..c83df6532321 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -120,6 +120,9 @@ stdenv.mkDerivation rec {
     runHook postInstallCheck
   '';
 
+  # Needed for the check in installCheckPhase
+  __darwinAllowLocalNetworking = true;
+
   passthru.tests = {
     vm-test = nixosTests.rabbitmq;
   };
