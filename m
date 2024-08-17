From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yarnInstallHook: init
Date: Sat, 17 Aug 2024 22:34:21 +0000
Message-ID: <328544.c2295014149@nixpkgs.nixlore.dev>
In-Reply-To: <328544@nixpkgs.nixlore.dev>
References: <328544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328544#issuecomment-2295014149
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When attempt to use `npmInstallHook` on a yarn project using `fetchYarnDeps`, npm frequently tries to connect to the internet during the `prune` step.
> 
> Turns out replacing `npm prune` with `yarn install --production=true ...` resolves this issue.
> 
> Right now this is just a copy-paste of `npmInstallHook`, but I expect some other tweaks to be necessary, so I did not try to modify `npmInstallHook` to work with yarn.

Only now I noticed the code duplication (sorry for my lack of concentration). I wish we could avoid it, as I doubt we'd ever need to modify yarn packages' manual pages and binaries installation (based on `jq` parsing of `package.json`) differently from other npm packages.

Perhaps we can make this `yarnInstallHook` essentially run `npmInstallHook` with `dontNpmPrune`, and then run `yarn install --production=true`? Also, note how in principal you should mention (somehow) all variables inherited from `npmInstallHook` such as `npmPackFlags`, `npmFlags` which are also used by the new hook you add.

Another option would be to remove the `npm prune` command from `npmInstallHook`, and add an `npmPruneHook`. Then we should do something like this:

```diff
diff --git i/pkgs/build-support/node/build-npm-package/default.nix w/pkgs/build-support/node/build-npm-package/default.nix
index 4bcbf3f14f2f..ca5df6f0f372 100644
--- i/pkgs/build-support/node/build-npm-package/default.nix
+++ w/pkgs/build-support/node/build-npm-package/default.nix
@@ -55,6 +55,8 @@
 , npmBuildHook ? null
   # Custom npmInstallHook
 , npmInstallHook ? null
+  # Custom npmPruneHook
+, npmPruneHook ? null
 , ...
 } @ args:
 
@@ -74,6 +76,7 @@ stdenv.mkDerivation (args // {
       (if npmConfigHook != null then npmConfigHook else npmHooks.npmConfigHook)
       (if npmBuildHook != null then npmBuildHook else npmHooks.npmBuildHook)
       (if npmInstallHook != null then npmInstallHook else npmHooks.npmInstallHook)
+      (if npmPruneHook != null then npmPruneHook else npmHooks.npmPruneHook)
       nodejs.python
     ]
     ++ lib.optionals stdenv.isDarwin [ cctools ];
```

And add `npmPruneHook` manually to expressions that use `npmInstallHook` directly.

What do you think?
