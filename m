From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pretix: pin geoip2 at 5.0.1
Date: Tue, 25 Feb 2025 23:33:14 +0000
Message-ID: <385121.patch.e3144303f50f@nixpkgs.nixlore.dev>
In-Reply-To: <385121@nixpkgs.nixlore.dev>
References: <385121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385121/commits/e3144303f50fa4c60c90aa69d84a82546cdfe2e6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index bb70a3ee2c5d..772235065416 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -25,6 +25,16 @@ let
         };
       });
 
+      geoip2 = super.geoip2.overridePythonAttrs rec {
+        version = "5.0.1";
+
+        src = fetchPypi {
+          pname = "geoip2";
+          inherit version;
+          hash = "sha256-kK+LbTaH877yUfJwitAXsw1ifRFEwAQOq8TJAXqAfYY=";
+        };
+      };
+
       stripe = super.stripe.overridePythonAttrs rec {
         version = "7.9.0";
 
