From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: don't patch & test overriden pytradfri package
Date: Sun, 02 Feb 2025 14:37:15 +0000
Message-ID: <378839.patch.075d541165a3@nixpkgs.nixlore.dev>
In-Reply-To: <378839@nixpkgs.nixlore.dev>
References: <378839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378839/commits/075d541165a381b2ef753ff46c941a7ad32ab56f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 7ccf9f601a40..7c3b7132aef5 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -222,6 +222,8 @@ let
           rev = "refs/tags/${version}";
           hash = "sha256-xOdTzG0bF5p1QpkXv2btwrVugQRjSwdAj8bXcC0IoQg=";
         };
+        patches = [ ];
+        doCheck = false;
       });
 
       slack-sdk = super.slack-sdk.overridePythonAttrs (oldAttrs: rec {
