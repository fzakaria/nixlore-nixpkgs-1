From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elixir: 1.15.x -> 1.16.x
Date: Thu, 04 Jan 2024 17:17:17 +0000
Message-ID: <278734.c1877478239@nixpkgs.nixlore.dev>
In-Reply-To: <278734@nixpkgs.nixlore.dev>
References: <278734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278734#issuecomment-1877478239
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the failure, I'm a bit puzzled by it
```
 Generated language_server app
elixir-ls> Running phase: buildPhase
elixir-ls> ==> elixir_ls_utils
elixir-ls> Generated elixir_ls_utils app
elixir-ls> ==> debug_adapter
elixir-ls> Compiling 1 file (.ex)
elixir-ls> Generated debug_adapter app
elixir-ls> ==> language_server
elixir-ls> Compiling 2 files (.ex)
elixir-ls>      warning: :dialyzer_cplt.from_file/1 is undefined (module :dialyzer_cplt
is not available or is yet to be defined)
elixir-ls>      │
elixir-ls>  145 │       :dialyzer_cplt.from_file(to_charlist(elixir_plt_path()))
elixir-ls>      │                      ~
elixir-ls>      │
elixir-ls>      └─ (language_server 0.18.1) lib/language_server/dialyzer/manifest.ex:145
:22: ElixirLS.LanguageServer.Dialyzer.Manifest.load_elixir_plt/0
elixir-ls>      └─ (language_server 0.18.1) lib/language_server/dialyzer/manifest.ex:200
:22: ElixirLS.LanguageServer.Dialyzer.Manifest.build_elixir_plt/0
elixir-ls>
elixir-ls>     warning: Mix.Dep.load_on_environment/1 is undefined or private
elixir-ls>     │
elixir-ls>  26 │ ...                   Mix.Dep.load_on_environment([])
elixir-ls>     │                               ~
elixir-ls>     │
elixir-ls>     └─ (language_server 0.18.1) lib/language_server/build.ex:26:37: ElixirLS.
LanguageServer.Build.build/3
elixir-ls>
elixir-ls>     warning: Macro.to_string/2 is deprecated. Use Macro.to_string/1 instead
elixir-ls>     │
elixir-ls>  75 │     Macro.to_string(ast, fn node, rendered ->
elixir-ls>     │           ~
elixir-ls>     │
elixir-ls>     └─ (language_server 0.18.1) lib/language_server/providers/execute_command
elixir-ls>
elixir-ls>      warning: Macro.to_string/2 is deprecated. Use Macro.to_string/1 instead
elixir-ls>      │
elixir-ls>  149 │           "\#{" <> Macro.to_string(arg, fun) <> "}"
elixir-ls>      │                          ~
elixir-ls>      │
elixir-ls>      └─ (language_server 0.18.1) lib/language_server/providers/execute_comman
elixir-ls>
elixir-ls>       warning: variable "origin" is unused (if the variable is not meant to b
elixir-ls>       │
elixir-ls>  1383 │   defp sanitize_function_name(name, origin) do
elixir-ls>       │                                     ~~~~~~
elixir-ls>       │
elixir-ls>       └─ (language_server 0.18.1) lib/language_server/providers/completion.ex
elixir-ls>
elixir-ls> warning: This task is deprecated. Consider switching to release2
elixir-ls>   (elixir_ls_utils 0.18.1) lib/mix.tasks.elixir_ls.release.ex:9: Mix.Tasks.El
ixirLs.Release.run/1
elixir-ls>   (mix 1.16.0) lib/mix/task.ex:478: anonymous fn/3 in Mix.Task.run_task/5
elixir-ls>   (elixir 1.16.0) lib/enum.ex:987: Enum."-each/2-lists^foreach/1-0-"/2
elixir-ls>   (mix 1.16.0) lib/mix/task.ex:478: anonymous fn/3 in Mix.Task.run_task/5
elixir-ls>   (mix 1.16.0) lib/mix/cli.ex:96: Mix.CLI.run_task/2
elixir-ls>   /nix/store/84mb29phzyfvjhn9rb6piygilbn4m6cs-elixir-1.16.0/bin/mix:2: (file)
elixir-ls>
elixir-ls> ** (UndefinedFunctionError) function Mix.Dep.load_on_environment/1 is undefin
ed or private
elixir-ls>     (mix 1.16.0) Mix.Dep.load_on_environment([env: :prod])
elixir-ls>     (mix_task_archive_deps 0.5.0) lib/mix/tasks/archive/build.deps.ex:61: Mix
elixir-ls>     (mix_task_archive_deps 0.5.0) lib/mix/tasks/archive/build.deps.ex:42: Mix.Tasks.Archive.Build.Deps.build_archives/1
elixir-ls>     (mix 1.16.0) lib/mix/task.ex:478: anonymous fn/3 in Mix.Task.run_task/5
elixir-ls>     (elixir_ls_utils 0.18.1) lib/mix.tasks.elixir_ls.release.ex:17: Mix.Tasks.ElixirLs.Release.run/1
elixir-ls>     (mix 1.16.0) lib/mix/task.ex:478: anonymous fn/3 in Mix.Task.run_task/5
elixir-ls>     (elixir 1.16.0) lib/enum.ex:987: Enum."-each/2-lists^foreach/1-0-"/2
elixir-ls>     (mix 1.16.0) lib/mix/task.ex:478: anonymous fn/3 in Mix.Task.run_task/5
```
I can potentially pin the elixir version for the ls to 1.15 for now.
