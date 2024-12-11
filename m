From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] homeassistant-satellite: drop
Date: Wed, 11 Dec 2024 16:52:47 +0000
Message-ID: <364274.patch.3b91b9fbba4b@nixpkgs.nixlore.dev>
In-Reply-To: <364274@nixpkgs.nixlore.dev>
References: <364274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364274/commits/3b91b9fbba4b3bb87a4212f55b6f8bfb682ff0dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been replaced by wyoming-satellite and the module has been migrated
to that on 2023-12-28.
---
 .../ho/homeassistant-satellite/package.nix    | 60 -------------------
 1 file changed, 60 deletions(-)
 delete mode 100644 pkgs/by-name/ho/homeassistant-satellite/package.nix

diff --git a/pkgs/by-name/ho/homeassistant-satellite/package.nix b/pkgs/by-name/ho/homeassistant-satellite/package.nix
deleted file mode 100644
index 8a07c104c8f5..000000000000
--- a/pkgs/by-name/ho/homeassistant-satellite/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "homeassistant-satellite";
-  version = "2.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "synesthesiam";
-    repo = "homeassistant-satellite";
-    rev = "v${version}";
-    hash = "sha256-iosutOpkpt0JJIMyALuQSDLj4jk57ITShVyPYlQgMFg=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
-
-  pythonRelaxDeps = [
-    "aiohttp"
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    aiohttp
-  ];
-
-  optional-dependencies = {
-    pulseaudio = with python3.pkgs; [
-      pasimple
-      pulsectl
-    ];
-    silerovad = with python3.pkgs; [
-      numpy
-      onnxruntime
-    ];
-    webrtc = with python3.pkgs; [
-      webrtc-noise-gain
-    ];
-  };
-
-  pythonImportsCheck = [
-    "homeassistant_satellite"
-  ];
-
-  # no tests
-  doCheck = false;
-
-  meta = with lib; {
-    changelog = "https://github.com/synesthesiam/homeassistant-satellite/blob/v${version}/CHANGELOG.md";
-    description = "Streaming audio satellite for Home Assistant";
-    homepage = "https://github.com/synesthesiam/homeassistant-satellite";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    mainProgram = "homeassistant-satellite";
-  };
-}
