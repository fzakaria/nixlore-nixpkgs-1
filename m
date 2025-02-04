From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] oterm: 0.7.3 -> 0.8.3
Date: Tue, 04 Feb 2025 16:23:55 +0000
Message-ID: <378400.rc1941500800@nixpkgs.nixlore.dev>
In-Reply-To: <378400.rc1938919206@nixpkgs.nixlore.dev>
References: <378400@nixpkgs.nixlore.dev> <378400.rc1938919206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378400#discussion_r1941500800
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pydantic
> +    sse-starlette
> +    starlette
> +    uvicorn
> +  ];
> +
> +  pythonImportsCheck = [ "mcp" ];
> +

Now that tests are enabled, they are failing. I have successfully solved several errors by adding the following:

```nix
  nativeCheckInputs = [
    pytestCheckHook
    typer
    uv
  ];

  preCheck = ''
    substituteInPlace tests/client/test_stdio.py --replace "/usr/bin/tee" "tee"
  '';

  preBuild = ''
    export HOME=$(pwd)
  '';
```

But now I'm stuck with this error, which I cannot find how to solve:

```
nix build .#python3Packages.mcp
warning: Git tree '/home/gaj/github.com/gaelj/nixpkgs' is dirty
error: builder for '/nix/store/32p2fgxh1gb6yr4ih5v46qwxchvcz3k7-python3.12-mcp-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       >             server_name=server_name,
       >         )
       >         assert success
       >     
       >         # Read the generated config
       >         config_file = mock_config_path / "claude_desktop_config.json"
       >         config = json.loads(config_file.read_text())
       >     
       >         # Get the command and args
       >         server_config = config["mcpServers"][server_name]
       >         command = server_config["command"]
       >         args = server_config["args"]
       >     
       >         test_args = [command] + args + ["--help"]
       >     
       >         result = subprocess.run(test_args, capture_output=True, text=True, timeout=5)
       >     
       > >       assert result.returncode == 0
       > E       AssertionError: assert 2 == 0
       > E        +  where 2 = CompletedProcess(args=['uv', 'run', '--with', 'mcp', 'mcp', 'run', '/build/mcp-1.2.0/test_server.py:app', '--help'], r...r='error: Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls\n').returncode
       >
       > tests/client/test_config.py:51: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/client/test_config.py::test_command_execution - AssertionError: assert 2 == 0
       > ======================== 1 failed, 141 passed in 1.05s =========================
       For full logs, run 'nix log /nix/store/32p2fgxh1gb6yr4ih5v46qwxchvcz3k7-python3.12-mcp-1.2.0.drv'.
```

Any help/tips would be much appreciated !
