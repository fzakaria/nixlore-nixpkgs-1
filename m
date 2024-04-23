From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] testers.testVersion: write version output as drv output
Date: Tue, 23 Apr 2024 15:12:51 +0000
Message-ID: <306307.patch.9eb687d5cc33@nixpkgs.nixlore.dev>
In-Reply-To: <306307@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307/commits/9eb687d5cc3345bf77f8a990396482fcef38c458
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that important but this is minimally more useful than an empty file.
---
 pkgs/build-support/testers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 1ea764b8dff3..0f695474581d 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -64,7 +64,7 @@
     }: runCommand "${package.name}-test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
       if output=$(${command} 2>&1); then
         if grep -Fw -- "${version}" - <<< "$output"; then
-          touch $out
+          echo "$output" > $out
         else
           echo "Version string '${version}' not found!" >&2
           echo "The output was:" >&2
