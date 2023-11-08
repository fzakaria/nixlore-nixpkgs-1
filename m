From: "Sebastian Zivota" <loewenheim@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sentry-cli: 2.21.2 -> 2.21.3
Date: Wed, 08 Nov 2023 15:47:31 +0000
Message-ID: <266288.patch.b9e4a171d04d@nixpkgs.nixlore.dev>
In-Reply-To: <266288@nixpkgs.nixlore.dev>
References: <266288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266288/commits/b9e4a171d04d16a1acb1aa392423b41744b6ae46
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also adds completions for bash, fish, and
zsh.
---
 pkgs/development/tools/sentry-cli/default.nix | 32 ++++++++++---------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/sentry-cli/default.nix b/pkgs/development/tools/sentry-cli/default.nix
index c5fa54b240be..612c555a4426 100644
--- a/pkgs/development/tools/sentry-cli/default.nix
+++ b/pkgs/development/tools/sentry-cli/default.nix
@@ -1,37 +1,39 @@
-{ rustPlatform
-, fetchFromGitHub
-, lib
-, openssl
-, pkg-config
-, stdenv
-, Security
-, SystemConfiguration
-}:
+{ rustPlatform, fetchFromGitHub, installShellFiles, lib, openssl, pkg-config
+, stdenv, Security, SystemConfiguration }:
 rustPlatform.buildRustPackage rec {
   pname = "sentry-cli";
-  version = "2.21.2";
+  version = "2.21.3";
 
   src = fetchFromGitHub {
     owner = "getsentry";
     repo = "sentry-cli";
     rev = version;
-    sha256 = "sha256-2CNV1y2/D2KrQylWqd5DDQYOAhR7pGeBFva1wysGZRw=";
+    sha256 = "sha256-qT32d+21vdP+CvserBXnMbMlYu3ZFVNS54hUHOFWQjU=";
   };
   doCheck = false;
 
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
 
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
-  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ]
+    ++ lib.optionals stdenv.isDarwin [ Security SystemConfiguration ];
+  nativeBuildInputs = [ installShellFiles pkg-config ];
 
-  cargoHash = "sha256-jZUL2/iLOITIfonXzJS/K6wRSPPb2aY9ASbq1KTf+kM=";
+  postInstall = ''
+    installShellCompletion --cmd sentry-cli \
+        --bash <($out/bin/sentry-cli completions bash) \
+        --fish <($out/bin/sentry-cli completions fish) \
+        --zsh <($out/bin/sentry-cli completions zsh)
+  '';
+
+  cargoHash = "sha256-7LCbeyTZf//5xVlSOU8EQj9xTmXZuDJ2KKPdioX67Uk=";
 
   meta = with lib; {
     homepage = "https://docs.sentry.io/cli/";
     license = licenses.bsd3;
     description = "A command line utility to work with Sentry";
-    changelog = "https://github.com/getsentry/sentry-cli/raw/${version}/CHANGELOG.md";
+    changelog =
+      "https://github.com/getsentry/sentry-cli/raw/${version}/CHANGELOG.md";
     maintainers = with maintainers; [ rizary loewenheim ];
   };
 }
