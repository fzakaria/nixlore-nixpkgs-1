From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.sounddevice: add cffi at build time for cross compilation
Date: Mon, 16 Sep 2024 08:44:01 +0000
Message-ID: <342238.patch.6372b78b40c5@nixpkgs.nixlore.dev>
In-Reply-To: <342238@nixpkgs.nixlore.dev>
References: <342238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342238/commits/6372b78b40c565c0c1ae2e52f43b254d50913ba9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes

> ModuleNotFoundError: No module named '_cffi_backend'
>
> ERROR Backend subprocess exited when trying to invoke build_wheel
---
 pkgs/development/python-modules/sounddevice/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
index 546e8a40bb8e..61f1f822020c 100644
--- a/pkgs/development/python-modules/sounddevice/default.nix
+++ b/pkgs/development/python-modules/sounddevice/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage rec {
     portaudio
   ];
 
+  nativeBuildInputs = [ cffi ];
+
   # No tests included nor upstream available.
   doCheck = false;
 
