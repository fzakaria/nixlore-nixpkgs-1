From: "bclaud" <bclaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: limited upkeep
Date: Wed, 05 Jun 2024 00:13:33 +0000
Message-ID: <317311.c2148610531@nixpkgs.nixlore.dev>
In-Reply-To: <317311@nixpkgs.nixlore.dev>
References: <317311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317311#issuecomment-2148610531
X-GitHub-Login: bclaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `fs` Erlang library is not building with `rebar3 rebar 3.23.0 on Erlang/OTP 27 Erts 15.0`. It is a dependency for `phoenix_live_reload`, for example. 
https://hex.pm/packages/fs

```sh
===> Analyzing applications...
===> Compiling fs
===> compile options: {erl_opts, [debug_info]}.
===> files to analyze ["/home/nclaud/projects/elixir/test_fs/deps/fs/src/fs_event_bridge.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/fs_sup.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/sys/inotifywait_win32.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/sys/inotifywait.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/sys/fsevents.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/sys/kqueue.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/fs.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/fs_app.erl",
                       "/home/nclaud/projects/elixir/test_fs/deps/fs/src/fs_server.erl"]
===> Compiling _build/default/plugins/pc/src/pc_port_env.erl failed
_build/default/plugins/pc/src/pc_port_env.erl:190:10: code:lib_dir/2 is deprecated; this functionality will be removed in a future release
```

It is probably not related to this PR, but I could not find any related issues on either the [rebar3](https://github.com/erlang/rebar3) or [fs](https://github.com/5HT/fs) repositories.

It builds successfully with `rebar 3.23.0 on Erlang/OTP 26 Erts 14.2.5`

fs v8.6.1 (latest)
