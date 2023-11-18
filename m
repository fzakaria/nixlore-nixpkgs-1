From: "Xavier Vello" <xavier.vello@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] datadog-agent: fix metric submission
Date: Sat, 18 Nov 2023 18:20:38 +0000
Message-ID: <268342.patch.fa6d090ba3bd@nixpkgs.nixlore.dev>
In-Reply-To: <268342@nixpkgs.nixlore.dev>
References: <268342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268342/commits/fa6d090ba3bd3e2a8c453e8d34897b9fc5842850
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/datadog-agent.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index b503cc5785c0..db581c55d2dd 100644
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
