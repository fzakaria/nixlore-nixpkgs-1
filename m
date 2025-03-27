From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=BA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/h2o: disable OCSP stapling in tests
Date: Thu, 27 Mar 2025 15:32:05 +0000
Message-ID: <393760.patch.54710e9cc13e@nixpkgs.nixlore.dev>
In-Reply-To: <393760@nixpkgs.nixlore.dev>
References: <393760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393760/commits/54710e9cc13e74f409c719ebf73da3a023560d9c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ACME certs are faked for testing & no need to contact a certificate
authority.
---
 nixos/tests/web-servers/h2o/basic.nix               | 2 ++
 nixos/tests/web-servers/h2o/tls-recommendations.nix | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
index 20cbae987744..7e854b5a1c58 100644
--- a/nixos/tests/web-servers/h2o/basic.nix
+++ b/nixos/tests/web-servers/h2o/basic.nix
@@ -68,6 +68,8 @@ in
                 ];
                 extraSettings = {
                   minimum-version = "TLSv1.3";
+                  # when using common ACME certs, disable talking to CA
+                  ocsp-update-interval = 0;
                 };
               };
               settings = {
diff --git a/nixos/tests/web-servers/h2o/tls-recommendations.nix b/nixos/tests/web-servers/h2o/tls-recommendations.nix
index 0bdfc68dcbe4..a99725f19b10 100644
--- a/nixos/tests/web-servers/h2o/tls-recommendations.nix
+++ b/nixos/tests/web-servers/h2o/tls-recommendations.nix
@@ -39,6 +39,10 @@ let
                   certificate-file = ../../common/acme/server/acme.test.cert.pem;
                 }
               ];
+              extraSettings = {
+                # when using common ACME certs, disable talking to CA
+                ocsp-update-interval = 0;
+              };
             };
             settings = {
               paths."/"."file.file" = "${hello_txt recommendations}";
