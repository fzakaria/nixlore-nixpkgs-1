From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: drop std-lib test dependency
Date: Mon, 20 Nov 2023 00:22:49 +0000
Message-ID: <268609.patch.ecab0bcab4ad@nixpkgs.nixlore.dev>
In-Reply-To: <268609@nixpkgs.nixlore.dev>
References: <268609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268609/commits/ecab0bcab4ade739f0f051148af0d15c8c5a822b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was only required for Python 3.9 support and dropped upstream back
in 2023/01.
---
 pkgs/servers/home-assistant/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 1c0de1007962..04485f013993 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -460,7 +460,6 @@ in python.pkgs.buildPythonApplication rec {
     pytestCheckHook
     requests-mock
     respx
-    stdlib-list
     syrupy
     tomli
     # required through tests/auth/mfa_modules/test_otp.py
