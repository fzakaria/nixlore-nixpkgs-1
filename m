From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/opentelemetry-collector: fix tests
Date: Mon, 08 Jul 2024 10:59:45 +0000
Message-ID: <325509.patch.031eb8aa79df@nixpkgs.nixlore.dev>
In-Reply-To: <325509@nixpkgs.nixlore.dev>
References: <325509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325509/commits/031eb8aa79dfad9cb2bf661c685def51a63a4176
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/opentelemetry-collector.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/opentelemetry-collector.nix b/nixos/tests/opentelemetry-collector.nix
index 9a56a22ca47e..98e597cf807b 100644
--- a/nixos/tests/opentelemetry-collector.nix
+++ b/nixos/tests/opentelemetry-collector.nix
@@ -12,7 +12,9 @@ in {
       enable = true;
       settings = {
         exporters.logging.verbosity = "detailed";
-        receivers.otlp.protocols.http = {};
+        receivers.otlp.protocols = {
+          http.endpoint = "0.0.0.0:${toString port}";
+        };
         service = {
           pipelines.logs = {
             receivers = [ "otlp" ];
