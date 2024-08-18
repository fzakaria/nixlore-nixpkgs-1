From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Sun, 18 Aug 2024 13:39:53 +0000
Message-ID: <334715.rc1720979406@nixpkgs.nixlore.dev>
In-Reply-To: <334715.rc1720964060@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev> <334715.rc1720964060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#discussion_r1720979406
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
> @@ -59,6 +69,20 @@ buildPythonPackage rec {
> [...]
> +    "test_nested_graph_interrupts"
> +    "test_pending_writes_resume"
> +    "test_fork_always_re_runs_nodes"
> +    "test_remove_message_via_state_update"
> +    "test_channel_values"
> +    "test_invoke_two_processes_in_out_interrupt"
> +    "test_cancel_graph_astream"
> +    "test_cancel_graph_astream_events_v2"

I tried, but the tests are creating new databases. How can I set `postgresqlTestHook` to allow the creation of new databases?

```
python3.12-langgraph> E           psycopg.OperationalError: connection failed: connection to server on socket "/build/run/postgresql/.s.PGSQL.5432" failed: FATAL:  database "test_dbtest_8ef268cfd72c4b14" does not exist
python3.12-langgraph> /nix/store/ig2q8f3w3mbl1q19qk1dz5ldgg0yk0nm-python3.12-psycopg-3.2.1/lib/python3.12/site-packages/psycopg/connection_async.py:135: OperationalError
```
