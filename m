From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.livekit-protocol: add updateScript
Date: Mon, 05 May 2025 08:32:24 +0000
Message-ID: <404310.patch.55347c193702@nixpkgs.nixlore.dev>
In-Reply-To: <404310@nixpkgs.nixlore.dev>
References: <404310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404310/commits/55347c1937026a5d389034e28607bd8a529fd623
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-protocol/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/livekit-protocol/default.nix b/pkgs/development/python-modules/livekit-protocol/default.nix
index 14aa92d3e9d0..cc4ab9da79df 100644
--- a/pkgs/development/python-modules/livekit-protocol/default.nix
+++ b/pkgs/development/python-modules/livekit-protocol/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   protobuf,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -32,6 +33,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "livekit" ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "protocol-v"; };
+
   meta = {
     description = "LiveKit real-time and server SDKs for Python";
     homepage = "https://github.com/livekit/python-sdks/";
