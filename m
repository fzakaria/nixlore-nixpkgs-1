From: "Xavier Vello" <xavier.vello@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: fix metric submission
Date: Sun, 26 Nov 2023 13:56:55 +0000
Message-ID: <270144.patch.206767a48406@nixpkgs.nixlore.dev>
In-Reply-To: <270144@nixpkgs.nixlore.dev>
References: <270144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270144/commits/206767a48406e7d531861eafee14d881e6c86586
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa6d090ba3bd3e2a8c453e8d34897b9fc5842850)
---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 8a40b290ae48..aac49a7b83b2 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -64,6 +64,7 @@ in buildGoModule rec {
     "process"
     "log"
     "secrets"
+    "zlib"
   ]
   ++ lib.optionals withSystemd [ "systemd" ]
   ++ extraTags;
