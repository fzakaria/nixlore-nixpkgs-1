From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Fix `repl` with a relative flake path
Date: Mon, 01 Apr 2024 18:25:25 +0000
Message-ID: <300335.c2030297861@nixpkgs.nixlore.dev>
In-Reply-To: <300335@nixpkgs.nixlore.dev>
References: <300335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300335#issuecomment-2030297861
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Is changing the existing test to be a relative path (e.g. diff below) good enough or would you prefer an additional test?

```diff
--- a/pkgs/os-specific/linux/nixos-rebuild/test/repl.nix
+++ b/pkgs/os-specific/linux/nixos-rebuild/test/repl.nix
@@ -115,7 +115,7 @@ runCommand "test-nixos-rebuild-repl" {
 
   expect ${writeText "test-nixos-rebuild-repl-expect" ''
     ${expectSetup}
-    spawn sh -c "nixos-rebuild repl --fast --flake path:\$HOME#testconf"
+    spawn sh -c "nixos-rebuild repl --fast --flake path:.#testconf"
 
     expect_simple "nix-repl>"
```
