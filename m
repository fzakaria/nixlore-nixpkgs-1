From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot-full: fix build
Date: Tue, 06 Feb 2024 23:12:29 +0000
Message-ID: <286836.patch.e598f4da92b8@nixpkgs.nixlore.dev>
In-Reply-To: <286836@nixpkgs.nixlore.dev>
References: <286836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286836/commits/e598f4da92b89ad5c6c2a5d510ae03f5199f27b4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot-dns-cloudflare/default.nix          | 3 +++
 pkgs/development/python-modules/certbot-dns-google/default.nix | 3 +++
 pkgs/development/python-modules/certbot-dns-ovh/default.nix    | 3 +++
 .../development/python-modules/certbot-dns-rfc2136/default.nix | 3 +++
 .../development/python-modules/certbot-dns-route53/default.nix | 3 +++
 5 files changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
index 2b66de576d27..22577e21c201 100644
--- a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
@@ -30,6 +30,9 @@ buildPythonPackage rec {
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
     "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+
+    # Monitor https://github.com/certbot/certbot/issues/9828 for a solution
+    "-W 'ignore:X509Extension support in pyOpenSSL is deprecated:DeprecationWarning'"
   ];
 
   meta = certbot.meta // {
diff --git a/pkgs/development/python-modules/certbot-dns-google/default.nix b/pkgs/development/python-modules/certbot-dns-google/default.nix
index 6d5ab6954e9d..d8b18b4eee23 100644
--- a/pkgs/development/python-modules/certbot-dns-google/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-google/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage rec {
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
     "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+
+    # Monitor https://github.com/certbot/certbot/issues/9828 for a solution
+    "-W 'ignore:X509Extension support in pyOpenSSL is deprecated:DeprecationWarning'"
   ];
 
   meta = certbot.meta // {
diff --git a/pkgs/development/python-modules/certbot-dns-ovh/default.nix b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
index d9b554c7a86c..bfb62c1fec77 100644
--- a/pkgs/development/python-modules/certbot-dns-ovh/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-ovh/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage rec {
     "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
     "-W 'ignore:Package lexicon.providers is deprecated and will be removed in Lexicon 4>=.:DeprecationWarning'"
     "-W 'ignore:Legacy configuration object has been used to load the ConfigResolver.:DeprecationWarning'"
+
+    # Monitor https://github.com/certbot/certbot/issues/9828 for a solution
+    "-W 'ignore:X509Extension support in pyOpenSSL is deprecated:DeprecationWarning'"
   ];
 
   meta = certbot.meta // {
diff --git a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
index 9278435e09f0..1db035232948 100644
--- a/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-rfc2136/default.nix
@@ -30,6 +30,9 @@ buildPythonPackage rec {
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
     "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+
+    # Monitor https://github.com/certbot/certbot/issues/9828 for a solution
+    "-W 'ignore:X509Extension support in pyOpenSSL is deprecated:DeprecationWarning'"
   ];
 
   meta = certbot.meta // {
diff --git a/pkgs/development/python-modules/certbot-dns-route53/default.nix b/pkgs/development/python-modules/certbot-dns-route53/default.nix
index 7637aec52b88..c2cc97bc1e80 100644
--- a/pkgs/development/python-modules/certbot-dns-route53/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-route53/default.nix
@@ -28,6 +28,9 @@ buildPythonPackage rec {
 
     # Monitor https://github.com/certbot/certbot/issues/9606 for a solution
     "-W 'ignore:pkg_resources is deprecated as an API:DeprecationWarning'"
+
+    # Monitor https://github.com/certbot/certbot/issues/9828 for a solution
+    "-W 'ignore:X509Extension support in pyOpenSSL is deprecated:DeprecationWarning'"
   ];
 
   sourceRoot = "${src.name}/certbot-dns-route53";
