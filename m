From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/prometheus-pushgateway: remove missing target
Date: Mon, 30 Dec 2024 10:22:08 +0000
Message-ID: <369347.patch.fe6c468ecc40@nixpkgs.nixlore.dev>
In-Reply-To: <369347@nixpkgs.nixlore.dev>
References: <369347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369347/commits/fe6c468ecc4099ad2c100865e0c99fb4e757608a
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-online.target isn't wanted by multi-user.target anymore.
---
 nixos/tests/prometheus/pushgateway.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/prometheus/pushgateway.nix b/nixos/tests/prometheus/pushgateway.nix
index 1b42c965ca50..fb8b6c091aa1 100644
--- a/nixos/tests/prometheus/pushgateway.nix
+++ b/nixos/tests/prometheus/pushgateway.nix
@@ -66,8 +66,6 @@ import ../make-test-python.nix (
         + "jq '.data.result[0].metric.version' | grep '\"${pkgs.prometheus-pushgateway.version}\"'"
       )
 
-      client.wait_for_unit("network-online.target")
-
       # Add a metric and check in Prometheus
       client.wait_until_succeeds(
         "echo 'some_metric 3.14' | curl --data-binary @- http://pushgateway:9091/metrics/job/some_job"
