From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Sun, 23 Feb 2025 14:36:35 +0000
Message-ID: <384323.r2635612136@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2635612136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is some really good work you've done here. I was hacking around with `vergen` but I wasn't sure of the correct arguments to give it so I'm glad that it could be put to rest here. 

No package code changes (no need to rebuild and test), just nitpicks:
- Place the `env` attribute before the vergen environment variables to distinguish it from the other attributes. I've just noticed this standard used in other package derivations that modify `vergen` so this is just to be consistent even though it is technically not needed.
- Since we are only building the ruffle desktop package. The extra paragraph referencing `exporter` and `scanner` in `meta.longDescription` will have to be removed. 

```diff
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index d8d50bbb35b2..7b18c2514da0 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -56,10 +56,10 @@ rustPlatform.buildRustPackage {
   useFetchCargoVendor = true;
   cargoHash = "sha256-DpCKu1XQc1JMw4EIMeD146N8GmgfmOVyZwDPD8zgD9w=";
 
-  VERGEN_IDEMPOTENT = "1";
-  VERGEN_GIT_SHA = version;
-  VERGEN_GIT_COMMIT_DATE = versionDate;
-  VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
+  env.VERGEN_IDEMPOTENT = "1";
+  env.VERGEN_GIT_SHA = version;
+  env.VERGEN_GIT_COMMIT_DATE = versionDate;
+  env.VERGEN_GIT_COMMIT_TIMESTAMP = "${versionDate}T00:00:00Z";
 
   nativeBuildInputs =
     [ jre_minimal ]
@@ -134,10 +134,6 @@ rustPlatform.buildRustPackage {
       Adobe Flash content. It is capable of running ActionScript 1, 2
       and 3 programs with machine-native performance thanks to being
       written in the Rust programming language.
-
-      This package for ruffle also includes the `exporter` and
-      `scanner` utilities which allow for generating screenshots as
-      PNGs and parsing `.swf` files in bulk respectively.
     '';
     homepage = "https://ruffle.rs/";
     downloadPage = "https://ruffle.rs/downloads";
```

Once these changes are applied: then "DLGTM" and we may have to wait for my co-maintainer (@jchv) to test on Darwin (unless you have a darwin machine). Since the PR only really touches the Linux platform I think this would be ready to merge anyway.
