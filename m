From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/loki: Added version string test to standalone test
Date: Mon, 20 May 2024 17:32:55 +0000
Message-ID: <313189.patch.fd34832d57e8@nixpkgs.nixlore.dev>
In-Reply-To: <313189@nixpkgs.nixlore.dev>
References: <313189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313189/commits/fd34832d57e8d3b23c79b252fa9dac742afe78b6
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/loki/standalone.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/loki/standalone.nix b/nixos/tests/loki/standalone.nix
index 1c67b0e7f7f2..b32f48718699 100644
--- a/nixos/tests/loki/standalone.nix
+++ b/nixos/tests/loki/standalone.nix
@@ -52,6 +52,11 @@
     machine.wait_for_unit("promtail.service")
     machine.wait_for_open_port(3100)
     machine.wait_for_open_port(9080)
+
+    machine.wait_until_succeeds(
+      "journalctl -o cat -u loki.service | grep 'Starting Loki' | grep 'version=${pkgs.grafana-loki.version}'"
+    )
+
     machine.succeed("echo 'Loki Ingestion Test' > /var/log/testlog")
     # should not have access to journal unless specified
     machine.fail(
