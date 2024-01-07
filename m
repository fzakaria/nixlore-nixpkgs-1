From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] home-assistant: add missed dependencies
Date: Sun, 07 Jan 2024 18:17:33 +0000
Message-ID: <279427.patch.914e0415a388@nixpkgs.nixlore.dev>
In-Reply-To: <279427@nixpkgs.nixlore.dev>
References: <279427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279427/commits/914e0415a388a581ea40c5c27f587e4aa579b308
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 494c4ba3af2b..72f9fd11c796 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -506,6 +506,9 @@ in python.pkgs.buildPythonApplication rec {
   propagatedBuildInputs = with python.pkgs; [
     # Only packages required in pyproject.toml
     aiohttp
+    aiohttp-cors
+    aiohttp-fast-url-dispatcher
+    aiohttp-zlib-ng
     astral
     async-timeout
     atomicwrites-homeassistant
