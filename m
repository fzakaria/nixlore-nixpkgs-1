From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/loki: Added test case for query journald string
Date: Mon, 20 May 2024 17:32:56 +0000
Message-ID: <313189.patch.83d804887768@nixpkgs.nixlore.dev>
In-Reply-To: <313189@nixpkgs.nixlore.dev>
References: <313189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313189/commits/83d804887768f9ddc4267bc4ec35b210c4e9e46b
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/loki/standalone.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/loki/standalone.nix b/nixos/tests/loki/standalone.nix
index b32f48718699..f1e2ce9827c6 100644
--- a/nixos/tests/loki/standalone.nix
+++ b/nixos/tests/loki/standalone.nix
@@ -65,5 +65,8 @@
     machine.wait_until_succeeds(
         "${pkgs.grafana-loki}/bin/logcli --addr='http://localhost:3100' query --no-labels '{job=\"varlogs\",filename=\"/var/log/testlog\"}' | grep -q 'Loki Ingestion Test'"
     )
+    machine.wait_until_succeeds(
+      "journalctl -o cat -u loki.service | grep 'executing query'"
+    )
   '';
 }
