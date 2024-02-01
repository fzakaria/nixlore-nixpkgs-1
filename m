From: "David Stritzl" <437018+davidstritzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio-core: add missing dependency on aarch64-darwin
Date: Thu, 01 Feb 2024 21:35:38 +0000
Message-ID: <285644.patch.294f8c690c0d@nixpkgs.nixlore.dev>
In-Reply-To: <285644@nixpkgs.nixlore.dev>
References: <285644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285644/commits/294f8c690c0dfed08cfafe4e4d98475a2d7bb767
X-GitHub-Login: davidstritzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chardet package was added as a dependency on aarch64-darwin
platforms upstream:
https://github.com/platformio/platformio-core/commit/9170eee
---
 pkgs/development/embedded/platformio/core.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index aa4e8e9600f6..d2d4418f13b9 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -72,7 +72,8 @@ with python3Packages; buildPythonApplication rec {
     uvicorn
     wsproto
     zeroconf
-
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isAarch64) [
+    chardet
   ];
 
   preCheck = ''
