From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.sounddevice: add cffi for cross compilation
Date: Mon, 16 Sep 2024 09:21:23 +0000
Message-ID: <342258.patch.ff00c002066c@nixpkgs.nixlore.dev>
In-Reply-To: <342258@nixpkgs.nixlore.dev>
References: <342258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342258/commits/ff00c002066c863e4f76be09aa51e98e396d4248
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes

> ModuleNotFoundError: No module named '_cffi_backend'
>
> ERROR Backend subprocess exited when trying to invoke build_wheel

during the build.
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
 
