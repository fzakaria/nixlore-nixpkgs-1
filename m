From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: 0.52.0 -> 0.53.0
Date: Fri, 20 Sep 2024 12:38:42 +0000
Message-ID: <342843.c2363643015@nixpkgs.nixlore.dev>
In-Reply-To: <342843@nixpkgs.nixlore.dev>
References: <342843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342843#issuecomment-2363643015
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, while building this with the default Erlang version works, building with Erlang 27 fails:

```
$ nix build .\#beam.packages.erlang_27.erlang-ls
error: builder for '/nix/store/diw37sq7gwh179n8zpmv7r3d6v7rsg26-json_polyfill-0.1.4.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > ===> Errors loading plugin rebar3_hex. Run rebar3 with DEBUG=1 set to see errors.
       > ===> Errors loading plugin rebar3_ex_doc. Run rebar3 with DEBUG=1 set to see errors.
       > ===> Analyzing applications...
       > ===> Compiling json_polyfill
       > rm: cannot remove '/private/tmp/nix-build-json_polyfill-0.1.4.drv-0/json_polyfill-0.1.4/_build/default/lib/json_polyfill/ebin/json.beam': No such file or directory
       > ===> Hook for erlc_compile failed!
       >
       >
       For full logs, run 'nix log /nix/store/diw37sq7gwh179n8zpmv7r3d6v7rsg26-json_polyfill-0.1.4.drv'.
error: 1 dependencies of derivation '/nix/store/vzcd54khk4j15ls7f2iiv044xrc55mgs-erlang-ls-0.53.0.drv' failed to build
```

The reason sems to be this line in the `json_polyfill` rebar config script:

[`[{erlc_compile, "rm \"$REBAR_DEPS_DIR/json_polyfill/ebin/json.beam\""}];`](https://github.com/williamthome/json_polyfill/blob/fcc444f5897105830d5ab1c79f82bf8e735e12a2/rebar.config.script#L10)

It attempts to run `rm "$REBAR_DEPS_DIR/json_polyfill/ebin/json.beam"`, which fails during the nix build.

Would love some help in fixing this, as this will probably pop up in other packages too.
