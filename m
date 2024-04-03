From: "Graham Reed" <greed@hypervolt.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prometheus-nats-exporter: regenerate test certificates during preCheck
Date: Wed, 03 Apr 2024 16:02:13 +0000
Message-ID: <301278.patch.d55c4a2990b6@nixpkgs.nixlore.dev>
In-Reply-To: <301278@nixpkgs.nixlore.dev>
References: <301278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301278/commits/d55c4a2990b6981e310b21aa87aa4763abcf55b3
X-GitHub-Login: greed42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The certificates checked in to the upstream github have ~1 month
validity, and so attempting to use the exporter when there isn't a
suitable cached derivation gives you, in part:

```
Running phase: checkPhase
...
2024/04/03 13:56:36 http: TLS handshake error from 127.0.0.1:52916: remote error: tls: bad certificate
--- FAIL: TestExporterHTTPS (0.04s)
    exporter_test.go:189: Received TLS error:  error from get: Get "https://127.0.0.1:39827/metrics": tls: failed to verify certificate: x509: certificate has expired or is not yet valid: current time 2024-04-03T13:56:36Z is after 2023-11-24T17:58:06Z
...
```

I checked 0.14.0; it's "better" in that the expiry is in January, 2024:

```
% openssl x509 -in client.pem -noout -dates
notBefore=Dec 20 23:26:08 2023 GMT
notAfter=Jan 19 23:26:08 2024 GMT
```
---
 .../servers/monitoring/prometheus/nats-exporter.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/nats-exporter.nix b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
index cbde80c5e2c2..1e26f2c224f8 100644
--- a/pkgs/servers/monitoring/prometheus/nats-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/nats-exporter.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub, openssl }:
 
 buildGoModule rec {
   pname = "prometheus-nats-exporter";
@@ -15,9 +15,20 @@ buildGoModule rec {
 
   ldflags = [ "-X main.version=${version}" ];
 
+  depsBuildBuild = [ openssl ];
+
   preCheck = ''
     # Fix `insecure algorithm SHA1-RSA` problem
     export GODEBUG=x509sha1=1;
+    # Test certs checked in to src github have a short expiry; about
+    # a month. Regenerate the certs (with the provided script) so we
+    # can still run the checkPhase.
+    (
+        set -euo pipefail -x
+        cd ./test/certs
+        rm -f -- ca.pem client.key client.pem server.key server.pem
+        bash -euo pipefail -x ./generate-certs.sh
+    )
   '';
 
   meta = with lib; {
