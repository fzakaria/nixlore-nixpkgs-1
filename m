From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.livekit-api: add updateScript
Date: Mon, 05 May 2025 08:32:25 +0000
Message-ID: <404310.patch.c451881bbae9@nixpkgs.nixlore.dev>
In-Reply-To: <404310@nixpkgs.nixlore.dev>
References: <404310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404310/commits/c451881bbae95b9c29c27fc699e274fa9bc506c8
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/livekit-api/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/livekit-api/default.nix b/pkgs/development/python-modules/livekit-api/default.nix
index 6a95357173bd..862fe59a6f0b 100644
--- a/pkgs/development/python-modules/livekit-api/default.nix
+++ b/pkgs/development/python-modules/livekit-api/default.nix
@@ -8,6 +8,7 @@
   protobuf,
   livekit-protocol,
   pytestCheckHook,
+  gitUpdater,
 }:
 
 buildPythonPackage rec {
@@ -43,6 +44,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "livekit" ];
 
+  passthru.updateScript = gitUpdater { rev-prefix = "api-v"; };
+
   meta = {
     description = "LiveKit real-time and server SDKs for Python";
     homepage = "https://github.com/livekit/python-sdks/";
