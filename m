From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/76] home-assistant: relax httpx, yarl constraints
Date: Mon, 27 Nov 2023 18:27:47 +0000
Message-ID: <270457.patch.2d8f709aa036@nixpkgs.nixlore.dev>
In-Reply-To: <270457@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457/commits/2d8f709aa0369aa640c190d1f2cd43849065d02e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking runtime dependencies for homeassistant-2023.11.3-py3-none-any.whl
  - httpx==0.25.0 not satisfied by version 0.25.2
  - yarl==1.9.2 not satisifeid by version 1.9.3
---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 5bb58e872cff..ee4171df924f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -386,8 +386,10 @@ in python.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "ciso8601"
     "cryptography"
+    "httpx"
     "lru-dict"
     "orjson"
+    "yarl"
   ];
 
   # copy tests early, so patches apply as they would to the git repo
