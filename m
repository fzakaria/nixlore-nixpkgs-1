From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Mon, 23 Jun 2025 08:33:32 +0000
Message-ID: <415770.c2995462454@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2995462454
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sarahec I didn't understand your comment since I'm using nixos-unstable, but I have waited for nixpkgs-unstable to be updated, and after a `nix flake update` and `nixos-rebuild`, I still observe the same issues: rebuild works and vectorcode doesn't.
I tried installing vectorcode from both nixos-unstable and nixpkgs-unstable.

Details
```console
$ vectorcode ls
WARNING: vectorcode.cli_utils : Loading default config.
WARNING: vectorcode.common : Starting bundled ChromaDB server at http://127.0.0.1:44281.
/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13: Error while finding module specification for 'chromadb.cli.cli' (ModuleNotFoundError: No module named 'chromadb')
Traceback (most recent call last):
  File "/nix/store/yfdhid1whqv2qrylpnwnh3y6zawhf9kh-vectorcode-0.6.12/bin/.vectorcode-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/yfdhid1whqv2qrylpnwnh3y6zawhf9kh-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/main.py", line 125, in main
    return asyncio.run(async_main())
           ~~~~~~~~~~~^^^^^^^^^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/asyncio/runners.py", line 195, in run
    return runner.run(main)
           ~~~~~~~~~~^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/asyncio/runners.py", line 118, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/asyncio/base_events.py", line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File "/nix/store/yfdhid1whqv2qrylpnwnh3y6zawhf9kh-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/main.py", line 78, in async_main
    server_process = await start_server(final_configs)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yfdhid1whqv2qrylpnwnh3y6zawhf9kh-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/common.py", line 109, in start_server
    await wait_for_server(server_url)
  File "/nix/store/yfdhid1whqv2qrylpnwnh3y6zawhf9kh-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/common.py", line 67, in wait_for_server
    raise TimeoutError(f"Server did not start within {timeout} seconds.")
TimeoutError: Server did not start within 10 seconds.
```
