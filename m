From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: disable failing network tests
Date: Sat, 21 Sep 2024 17:21:12 +0000
Message-ID: <343541.patch.b37957f41e53@nixpkgs.nixlore.dev>
In-Reply-To: <343541@nixpkgs.nixlore.dev>
References: <343541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343541/commits/b37957f41e53cb0c5aaff4aebb92853167945636
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/273305124/nixlog/1
---
 pkgs/development/web/nodejs/nodejs.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 07c945e2b230..08c662267d01 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -294,15 +294,30 @@ let
         "test-child-process-exec-env"
         "test-child-process-uid-gid"
         "test-fs-write-stream-eagain"
+        "test-https-client-checkServerIdentity"
         "test-https-foafssl"
+        "test-https-strict"
         "test-process-euid-egid"
         "test-process-initgroups"
         "test-process-setgroups"
         "test-process-uid-gid"
         "test-setproctitle"
+        "test-tls-cert-regression"
         "test-tls-cli-max-version-1.3"
         "test-tls-client-auth"
+        "test-tls-client-getephemeralkeyinfo"
+        "test-tls-client-mindhsize"
+        "test-tls-client-renegotiation-13"
+        "test-tls-client-verify"
+        "test-tls-getcipher"
+        "test-tls-junk-closes-server"
+        "test-tls-junk-server"
+        "test-tls-multi-key"
+        "test-tls-multiple-cas-as-string"
+        "test-tls-peer-certificate-encoding"
+        "test-tls-set-ciphers"
         "test-tls-sni-option"
+        "test-tls-sni-server-client"
         # This is a bit weird, but for some reason fs watch tests fail with
         # sandbox.
         "test-fs-promises-watch"
