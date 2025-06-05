From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: use testers.testVersion instead of versionCheckHook
Date: Thu, 05 Jun 2025 05:55:39 +0000
Message-ID: <414140.r2898962459@nixpkgs.nixlore.dev>
In-Reply-To: <414140@nixpkgs.nixlore.dev>
References: <414140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414140#pullrequestreview-2898962459
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It might make sense to then restore the behavior from before transitioning to `versionCheckHook`, though passthru tester is a good call:
```diff
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 074e24725fc6..462574d21071 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -92,6 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstallCheck = ''
+    $bin/bin/jq --help >/dev/null
     $bin/bin/jq -r '.values[1]' <<< '{"values":["hello","world"]}' | grep '^world$' > /dev/null
   '';

```
See https://github.com/NixOS/nixpkgs/blob/c2a03962b8e24e669fb37b7df10e7c79531ff1a4/pkgs/by-name/jq/jq/package.nix#L85-L88

I can now confirm the stdenv fail, and this PR fixes that.
`jq` passthru tester does seem to work as expected. Thank you!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
