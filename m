From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/opentelemetry-collector: fix tests
Date: Tue, 03 Jun 2025 13:25:23 +0000
Message-ID: <413597.patch.aedca008131a@nixpkgs.nixlore.dev>
In-Reply-To: <413597@nixpkgs.nixlore.dev>
References: <413597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413597/commits/aedca008131af6f22c4bf5cff02b119e6facf23a
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes:

```text
otelcol[891]: error decoding 'exporters': the logging exporter has been deprecated, use the debug exporter instead
```

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/tests/opentelemetry-collector.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/opentelemetry-collector.nix b/nixos/tests/opentelemetry-collector.nix
index df319e5c7df9..5498bbdd5fa9 100644
--- a/nixos/tests/opentelemetry-collector.nix
+++ b/nixos/tests/opentelemetry-collector.nix
@@ -15,14 +15,14 @@ in
       services.opentelemetry-collector = {
         enable = true;
         settings = {
-          exporters.logging.verbosity = "detailed";
+          exporters.debug.verbosity = "detailed";
           receivers.otlp.protocols = {
             http.endpoint = "0.0.0.0:${toString port}";
           };
           service = {
             pipelines.logs = {
               receivers = [ "otlp" ];
-              exporters = [ "logging" ];
+              exporters = [ "debug" ];
             };
           };
         };
