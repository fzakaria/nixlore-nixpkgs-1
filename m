From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vectorcode: fails to start bundled chromadb
Date: Fri, 20 Jun 2025 15:25:47 +0000
Message-ID: <415770.c2992037237@nixpkgs.nixlore.dev>
In-Reply-To: <415770@nixpkgs.nixlore.dev>
References: <415770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415770#issuecomment-2992037237
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**nixos-unstable** got updated today, and I gave it another try:

Console traceback
```console
$ gcam "update hydenix to v4.3.0"
WARNING: vectorcode.cli_utils : Loading default config.
WARNING: vectorcode.common : Starting bundled ChromaDB server at http://127.0.0.1:43085.
/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13: Error while finding module specification for 'chromadb.cli.cli' (ModuleNotFoundError: No module named 'chromadb')
Traceback (most recent call last):
  File "/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12/bin/.vectorcode-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/main.py", line 125, in main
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
  File "/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/main.py", line 78, in async_main
    server_process = await start_server(final_configs)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/common.py", line 109, in start_server
    await wait_for_server(server_url)
  File "/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12/lib/python3.13/site-packages/vectorcode/common.py", line 67, in wait_for_server
    raise TimeoutError(f"Server did not start within {timeout} seconds.")
TimeoutError: Server did not start within 10 seconds.
```
```console
$ nix-store -qR /run/current-system | grep -E '/nix/store' | grep -E 'vectorcode|chromadb'
/nix/store/rh1izjx2h653jh1vy1pghzs1iwsqb6c4-python3.13-chromadb-0.6.3
/nix/store/5ri8j2fqbk51cms566hisnl239a3jrgw-vectorcode-0.6.12
```
I understand that vectorcode and chromadb are both using python 3.13, and that vectorcode installs the old v0.6.3 for now (as was done with chromadb_0 a few days earlier).

But with vectorcode auto-installing chromadb, the chromadb service is not available anymore.

I can start chroma manually

Details
```console
$ /nix/store/rh1izjx2h653jh1vy1pghzs1iwsqb6c4-python3.13-chromadb-0.6.3/bin/chroma run --host 127.0.0.1 --port 43085


                (((((((((    (((((####
             ((((((((((((((((((((((#########
           ((((((((((((((((((((((((###########
         ((((((((((((((((((((((((((############
        (((((((((((((((((((((((((((#############
        (((((((((((((((((((((((((((#############
         (((((((((((((((((((((((((##############
         ((((((((((((((((((((((((##############
           (((((((((((((((((((((#############
             ((((((((((((((((##############
                (((((((((    #########



Running Chroma

Saving data to: ./chroma_data
Connect to chroma at: http://127.0.0.1:43085
Getting started guide: https://docs.trychroma.com/getting-started


INFO:     [20-06-2025 17:35:24] Set chroma_server_nofile to 65535
INFO:     [20-06-2025 17:35:24] Anonymized telemetry enabled. See                     https://docs.trychroma.com/telemetry for more information.
DEBUG:    [20-06-2025 17:35:24] Starting component System
DEBUG:    [20-06-2025 17:35:24] Starting component OpenTelemetryClient
DEBUG:    [20-06-2025 17:35:24] Starting component SqliteDB
DEBUG:    [20-06-2025 17:35:24] Starting component SimpleQuotaEnforcer
DEBUG:    [20-06-2025 17:35:24] Starting component Posthog
DEBUG:    [20-06-2025 17:35:24] Starting component SimpleRateLimitEnforcer
DEBUG:    [20-06-2025 17:35:24] Starting component LocalSegmentManager
DEBUG:    [20-06-2025 17:35:24] Starting component LocalExecutor
DEBUG:    [20-06-2025 17:35:24] Starting component SegmentAPI
DEBUG:    [20-06-2025 17:35:24] Starting component SimpleAsyncRateLimitEnforcer
INFO:     [20-06-2025 17:35:24] Started server process [3332543]
INFO:     [20-06-2025 17:35:24] Waiting for application startup.
INFO:     [20-06-2025 17:35:24] Application startup complete.
INFO:     [20-06-2025 17:35:24] Uvicorn running on http://127.0.0.1:43085 (Press CTRL+C to quit)
```
But vectorcode still tries to start the server by itself and fails to find the module (because chroma is an executable, not a module).
Not sure how to debug this further
