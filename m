From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mobilizon: 4.0.0 -> 4.0.2
Date: Mon, 11 Dec 2023 18:31:10 +0000
Message-ID: <273605.patch.ae2da37d62d4@nixpkgs.nixlore.dev>
In-Reply-To: <273605@nixpkgs.nixlore.dev>
References: <273605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273605/commits/ae2da37d62d43f27c5dcf770230aa276cb1eaa9b
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mobilizon/cacerts_get.patch | 16 ----------------
 pkgs/servers/mobilizon/common.nix        | 22 ++++++++--------------
 pkgs/servers/mobilizon/mix.nix           | 13 +++++++++++++
 3 files changed, 21 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/servers/mobilizon/cacerts_get.patch

diff --git a/pkgs/servers/mobilizon/cacerts_get.patch b/pkgs/servers/mobilizon/cacerts_get.patch
deleted file mode 100644
index 6fb8aed11f95..000000000000
--- a/pkgs/servers/mobilizon/cacerts_get.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/config/config.exs b/config/config.exs
-index d75b2e10a..d46ebffd2 100644
---- a/config/config.exs
-+++ b/config/config.exs
-@@ -128,7 +128,9 @@ config :mobilizon, Mobilizon.Web.Email.Mailer,
-   tls_options: [
-     verify: :verify_peer,
-     versions: [:"tlsv1.2", :"tlsv1.3"],
--    cacerts: :public_key.cacerts_get(),
-+    cacerts: if System.get_env("SSL_CERT_FILE") != nil and :public_key.cacerts_load(System.get_env("SSL_CERT_FILE")) == :ok do
-+        :public_key.cacerts_get()
-+      end,
-     server_name_indication: ~c"localhost",
-     depth: 99
-   ],
-
diff --git a/pkgs/servers/mobilizon/common.nix b/pkgs/servers/mobilizon/common.nix
index 33075646c675..4a97ae7bfa1d 100644
--- a/pkgs/servers/mobilizon/common.nix
+++ b/pkgs/servers/mobilizon/common.nix
@@ -1,19 +1,13 @@
-{ fetchFromGitLab, applyPatches }: rec {
+{ fetchFromGitLab }: rec {
 
   pname = "mobilizon";
-  version = "4.0.0";
+  version = "4.0.2";
 
-  src = applyPatches {
-    src = fetchFromGitLab {
-      domain = "framagit.org";
-      owner = "framasoft";
-      repo = pname;
-      rev = version;
-      sha256 = "sha256-PslcIS+HjGTx8UYhb7BG2OgLXfIWHDouuiogA/rq/7M=";
-    };
-    patches = [
-      # See https://framagit.org/framasoft/mobilizon/-/merge_requests/1452
-      ./cacerts_get.patch
-    ];
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = "framasoft";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-Ri1qCiQaKlSTSSGWHzFqYBCoTEMtOtwe0Kli466dv4M=";
   };
 }
diff --git a/pkgs/servers/mobilizon/mix.nix b/pkgs/servers/mobilizon/mix.nix
index a21b75926ce5..60d212d7fa07 100644
--- a/pkgs/servers/mobilizon/mix.nix
+++ b/pkgs/servers/mobilizon/mix.nix
@@ -1789,6 +1789,19 @@ let
       beamDeps = [ combine gettext tzdata ];
     };
 
+    tls_certificate_check = buildRebar3 rec {
+      name = "tls_certificate_check";
+      version = "1.20.0";
+
+      src = fetchHex {
+        pkg = "tls_certificate_check";
+        version = "${version}";
+        sha256 = "ab57b74b1a63dc5775650699a3ec032ec0065005eff1f020818742b7312a8426";
+      };
+
+      beamDeps = [ ssl_verify_fun ];
+    };
+
     tz_world = buildMix rec {
       name = "tz_world";
       version = "1.3.1";
