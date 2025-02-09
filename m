From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python313Packages.azure-iot-device: mark broken with paho-mqtt v2
Date: Sun, 09 Feb 2025 21:55:20 +0000
Message-ID: <380736.patch.ab15130c1a8a@nixpkgs.nixlore.dev>
In-Reply-To: <380736@nixpkgs.nixlore.dev>
References: <380736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380736/commits/ab15130c1a8a76cea8fd5bf8ee4728d209bedbb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-iot-device/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/azure-iot-device/default.nix b/pkgs/development/python-modules/azure-iot-device/default.nix
index cae7ceb73efc..08928f7bcba1 100644
--- a/pkgs/development/python-modules/azure-iot-device/default.nix
+++ b/pkgs/development/python-modules/azure-iot-device/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
+    # https://github.com/Azure/azure-iot-sdk-python/issues/1196
+    broken = lib.versionAtLeast paho-mqtt.version "2";
     description = "Microsoft Azure IoT Device Library for Python";
     homepage = "https://github.com/Azure/azure-iot-sdk-python";
     license = licenses.mit;
