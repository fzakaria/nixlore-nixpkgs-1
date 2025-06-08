From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sun, 08 Jun 2025 09:13:57 +0000
Message-ID: <407920.c2953798623@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2953798623
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, omnigres on darwin is still broken with this now:

```
[ 28%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/deps/cloexec/cloexec.c.o
Undefined symbols for architecture arm64:
  "_BlessTupleDesc", referenced from:
      _execute_parameterized in omni_sql.c.o

[... lots of others ...]

  "_work_mem", referenced from:
      _raw_statements in omni_sql.c.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [extensions/omni_httpc/omni_sql/CMakeFiles/omni_sql.dir/build.make:102: extensions/omni_httpc/omni_sql/omni_sql--0.5.1.so] Error 1
make[1]: *** [CMakeFiles/Makefile2:5109: extensions/omni_httpc/omni_sql/CMakeFiles/omni_sql.dir/all] Error 2
```
