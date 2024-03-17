From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: propagate hass-nabucasa
Date: Sun, 17 Mar 2024 15:02:50 +0000
Message-ID: <296676.patch.3c9fad42d259@nixpkgs.nixlore.dev>
In-Reply-To: <296676@nixpkgs.nixlore.dev>
References: <296676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296676/commits/3c9fad42d259b36b3e5a383ace74f8d387ff9c3e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was promoted to a core dependency in 2024.3.1, and that was missed during
the build, because it enters the environment through test dependencies
through `default_config`, which satifies the dependency check.
---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 2d7b18a10bf0..74cf6ff27817 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -482,6 +482,7 @@ in python.pkgs.buildPythonApplication rec {
     certifi
     ciso8601
     cryptography
+    hass-nabucasa
     httpx
     home-assistant-bluetooth
     ifaddr
