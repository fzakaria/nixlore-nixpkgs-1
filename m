From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Tue, 03 Nov 2026 22:57:00 +0000
Message-ID: <263295.c6617603055@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-6617603055
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 With this patch:

```diff
diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 2c3ea0ff0732..e16830d5035e 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -29,6 +29,8 @@
   includeBroken ? false,
   # Customize the config used to evaluate nixpkgs
   extraNixpkgsConfig ? { },
+  # Whether to abort on warnings for getting stack traces
+  abortOnWarn ? false,
 }:
 
 let
@@ -110,6 +112,7 @@ let
         export GC_LARGE_ALLOC_WARN_INTERVAL=1000
 
         export NIX_SHOW_STATS=1
+        export NIX_ABORT_ON_WARN=${toString abortOnWarn}
         export NIX_SHOW_STATS_PATH="$outputDir/stats/$myChunk"
         echo "Chunk $myChunk on $system start"
         set +e
```

You can run

```
nix-build ci -A eval.singleSystem --arg abortOnWarn true
```

to get stack traces of the failures :)
