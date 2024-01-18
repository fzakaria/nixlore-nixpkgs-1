From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentelemetry-collector-contrib: disable check
Date: Thu, 18 Jan 2024 15:59:07 +0000
Message-ID: <281809.patch.08b58d78541a@nixpkgs.nixlore.dev>
In-Reply-To: <281809@nixpkgs.nixlore.dev>
References: <281809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281809/commits/08b58d78541aee8dd6e203070012e871971aed19
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in
https://github.com/open-telemetry/opentelemetry-collector-contrib/issues/31678,
the tests inside cmd/otelcontrib can't be run any more.
---
 pkgs/tools/misc/opentelemetry-collector/contrib.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
index 7668bf0a8daa..bad1051fcc64 100644
--- a/pkgs/tools/misc/opentelemetry-collector/contrib.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
@@ -39,14 +39,7 @@ buildGoModule rec {
   # it instead of trusting the global $PATH.
   propagatedBuildInputs = lib.optionals withSystemd [ systemdMinimal ];
 
-  preCheck = "export CGO_ENABLED=1";
-
-  checkFlags = [
-    # collectd test tries and fails to bind to port 8081
-    # mezo test tries to reach external service
-    # memory_ballast test fails on darwin for mysterious reasons.
-    "-skip=TestDefaultReceivers/collectd|TestDefaultExporters/mezmo${lib.optionalString stdenv.isDarwin "|TestDefaultExtensions/memory_ballast"}"
-  ];
+  doCheck = false;
 
   ldflags = [
     "-s"
