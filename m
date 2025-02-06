From: "tmillr" <tmillr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.101.0 -> 0.102.0
Date: Thu, 06 Feb 2025 04:16:13 +0000
Message-ID: <379627.c2638785289@nixpkgs.nixlore.dev>
In-Reply-To: <379627@nixpkgs.nixlore.dev>
References: <379627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379627#issuecomment-2638785289
X-GitHub-Login: tmillr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Happy to skip those tests to move on with the update. Just make sure to add a comment as to why we are skipping.
> 
> Do you know how can I ignore single test without change source? (If you know, you can commit to this pr)

@MisileLab
There's no way to skip just one test here (without modifying the src), so you'll have to skip this whole group of `dataframe::to_repr` code examples that are being tested:

```diff
   checkPhase = ''
     runHook preCheck
     (
       # The skipped tests all fail in the sandbox because in the nushell test playground,
       # the tmp $HOME is not set, so nu falls back to looking up the passwd dir of the build
       # user (/var/empty). The assertions however do respect the set $HOME.
       set -x
       HOME=$(mktemp -d) cargo test -j $NIX_BUILD_CORES --offline -- \
         --test-threads=$NIX_BUILD_CORES \
         --skip=repl::test_config_path::test_default_config_path \
         --skip=repl::test_config_path::test_xdg_config_bad \
-        --skip=repl::test_config_path::test_xdg_config_empty
+        --skip=repl::test_config_path::test_xdg_config_empty \
+        --skip=dataframe::command::core::to_repr::test::test_examples
     )
     runHook postCheck
   '';
```

That should do it I think. Make sure it is indented/formatted correctly and put a comment near there as to why that test is getting skipped.

It might also be a good idea to report this test failure in [nushell's issues](https://github.com/nushell/nushell/issues)? Particularly if the test failure is not caused by nix or nix's build environment.
