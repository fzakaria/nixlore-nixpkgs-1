From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: specify temp Nix store for Nix commands
Date: Thu, 19 Jun 2025 13:06:06 +0000
Message-ID: <418153.patch.be0eedeabea7@nixpkgs.nixlore.dev>
In-Reply-To: <418153@nixpkgs.nixlore.dev>
References: <418153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418153/commits/be0eedeabea79bfa89cd689a84530dc68070d283
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I ran this on macOS:

```
nix build -f ci eval.singleSystem --argstr evalSystem aarch64-darwin --arg chunkSize 10000 --arg quickTest true -L --no-link
```

I get an error:

```
attrpaths-superset.json> error: creating directory '/nix/store/.links': Operation not permitted
```

It seems Nix commands executed to generate `attrpaths-superset.json` and
run `nixpkgs-eval-*` try to unconditionally create `.links` directory in
Nix store.

This change points them to an empty Nix Store in a temporary directory.
---
 ci/eval/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index efe216c98f5c..3c600e68e927 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -55,6 +55,7 @@ let
       }
       ''
         export NIX_STATE_DIR=$(mktemp -d)
+        export NIX_STORE_DIR=$(mktemp -d)
         mkdir $out
         export GC_INITIAL_HEAP_SIZE=4g
         command time -f "Attribute eval done [%MKB max resident, %Es elapsed] %C" \
@@ -144,6 +145,7 @@ let
       }
       ''
         export NIX_STATE_DIR=$(mktemp -d)
+        export NIX_STORE_DIR=$(mktemp -d)
         nix-store --init
 
         echo "System: $evalSystem"
