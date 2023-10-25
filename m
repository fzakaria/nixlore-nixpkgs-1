From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki-js: Fails to fetch online content
Date: Wed, 25 Oct 2023 11:51:24 +0000
Message-ID: <263153.c1779096312@nixpkgs.nixlore.dev>
In-Reply-To: <263153@nixpkgs.nixlore.dev>
References: <263153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263153#issuecomment-1779096312
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce. Just tried this out in an interactive VM test session (this doesn't run in the sandbox and thus has a working internet connection):

```
>>>     result = machine.succeed(
...         "curl -sSf localhost:3000/finalize -X POST -d "
...         + "@/nix/store/dnrw9720vpqlfh97rjdmj2fhkbpmi0g1-finalize.json -H 'Content-Type: ap
... plication/json' "
...         + "| jq .ok | xargs echo"
...     )
...     assert result.strip() == "true", f"Expected true, got {result}"
machine: must succeed: curl -sSf localhost:3000/finalize -X POST -d @/nix/store/dnrw9720vpqlfh97rjdmj2fhkbpmi0g1-finalize.json -H 'Content-Type: application/json' | jq .ok | xargs echo
machine # [  761.431426] node[903]: 2023-10-25T11:16:30.370Z [MASTER] info: Creating data directories...
machine # [  761.442620] node[903]: 2023-10-25T11:16:30.381Z [MASTER] info: Generating certificates...
machine # [  761.585737] node[903]: 2023-10-25T11:16:30.524Z [MASTER] info: Persisting config to DB...
machine # [  761.782535] node[903]: 2023-10-25T11:16:30.720Z [MASTER] info: Installing default locale...
machine # [  761.787430] node[903]: 2023-10-25T11:16:30.726Z [MASTER] info: Creating default groups...
machine # [  761.823935] node[903]: 2023-10-25T11:16:30.763Z [MASTER] info: Loaded 7 new editors: [ OK ]
machine # [  761.859638] node[903]: 2023-10-25T11:16:30.798Z [MASTER] info: Loaded 12 new loggers: [ OK ]
machine # [  761.925115] node[903]: 2023-10-25T11:16:30.864Z [MASTER] info: Loaded 27 new renderers: [ OK ]
machine # [  761.954141] node[903]: 2023-10-25T11:16:30.893Z [MASTER] info: Loaded 9 new search engines: [ OK ]
machine # [  761.998484] node[903]: 2023-10-25T11:16:30.937Z [MASTER] info: Loaded 11 new storage targets: [ OK ]
machine # [  761.999326] node[903]: 2023-10-25T11:16:30.938Z [MASTER] info: Creating root administrator...
machine # [  762.299433] node[903]: 2023-10-25T11:16:31.238Z [MASTER] info: Creating guest account...
machine # [  762.307648] node[903]: 2023-10-25T11:16:31.246Z [MASTER] info: Creating default site navigation
machine # [  762.312232] node[903]: 2023-10-25T11:16:31.251Z [MASTER] info: Setup is complete!
machine # [  762.315055] node[903]: 2023-10-25T11:16:31.254Z [MASTER] info: Stopping Setup...
machine # [  762.317365] node[903]: 2023-10-25T11:16:31.256Z [MASTER] info: Setup stopped. Starting Wiki.js...
(finished: must succeed: curl -sSf localhost:3000/finalize -X POST -d @/nix/store/dnrw9720vpqlfh97rjdmj2fhkbpmi0g1-finalize.json -H 'Content-Type: application/json' | jq .ok | xargs echo, in 0.95 seconds)
>>> machine # [  764.175776] node[903]: 2023-10-25T11:16:33.114Z [MASTER] warn: Mail is not setup! Please set the configuration in the administration area!
machine # [  764.454569] node[903]: 2023-10-25T11:16:33.393Z [MASTER] info: Loading GraphQL Schema...
machine # [  766.053371] node[903]: 2023-10-25T11:16:34.992Z [MASTER] info: GraphQL Schema: [ OK ]
machine # [  766.398769] node[903]: 2023-10-25T11:16:35.337Z [MASTER] info: HTTP Server on port: [ 3000 ]
machine # [  766.438564] node[903]: 2023-10-25T11:16:35.377Z [MASTER] info: HTTP Server: [ RUNNING ]
machine # [  766.514762] node[903]: 2023-10-25T11:16:35.453Z [MASTER] info: Loaded 16 new analytics providers: [ OK ]
machine # [  766.543967] node[903]: 2023-10-25T11:16:35.483Z [MASTER] info: Loaded 21 authentication strategies: [ OK ]                                                                                                                                          [F2] Menu - CPython 3.11.5 
machine # [  766.557784] node[903]: 2023-10-25T11:16:35.496Z [MASTER] info: Loaded 4 new comment providers: [ OK ]
machine # [  766.571366] node[903]: 2023-10-25T11:16:35.510Z [MASTER] info: No new editors found: [ SKIPPED ]
machine # [  766.592920] node[903]: 2023-10-25T11:16:35.532Z [MASTER] info: No new loggers found: [ SKIPPED ]
machine # [  766.640822] node[903]: 2023-10-25T11:16:35.580Z [MASTER] info: No new renderers found: [ SKIPPED ]
machine # [  766.665427] node[903]: 2023-10-25T11:16:35.604Z [MASTER] info: No new search engines found: [ SKIPPED ]
machine # [  766.693831] node[903]: 2023-10-25T11:16:35.633Z [MASTER] info: No new storage targets found: [ SKIPPED ]
machine # [  766.695559] node[903]: 2023-10-25T11:16:35.634Z [MASTER] info: Checking for installed optional extensions...
machine # [  766.724543] node[903]: 2023-10-25T11:16:35.663Z [MASTER] info: Optional extension git is installed. [ OK ]
machine # [  766.739159] node[903]: 2023-10-25T11:16:35.678Z [MASTER] info: Optional extension pandoc was not found on this system. [ SKIPPED ]
machine # [  766.752386] node[903]: 2023-10-25T11:16:35.691Z [MASTER] info: Optional extension puppeteer was not found on this system. [ SKIPPED ]
machine # [  766.755395] node[903]: 2023-10-25T11:16:35.694Z [MASTER] info: Optional extension sharp was not found on this system. [ SKIPPED ]
machine # [  766.764051] node[903]: 2023-10-25T11:16:35.703Z [MASTER] info: Authentication Strategy Local: [ OK ]
machine # [  768.016487] node[903]: 2023-10-25T11:16:36.955Z [MASTER] info: (COMMENTS/DEFAULT) Initializing...
machine # [  768.017244] node[903]: 2023-10-25T11:16:36.956Z [MASTER] info: (COMMENTS/DEFAULT) Initialization completed.
machine # [  768.029168] node[903]: 2023-10-25T11:16:36.968Z [MASTER] info: Purging orphaned upload files...
machine # [  768.036893] node[903]: 2023-10-25T11:16:36.976Z [MASTER] info: Syncing locales with Graph endpoint...
machine # [  768.039222] node[903]: 2023-10-25T11:16:36.978Z [MASTER] info: Fetching latest updates from Graph endpoint...
machine # [  768.286019] node[903]: 2023-10-25T11:16:37.225Z [MASTER] info: Purging orphaned upload files: [ COMPLETED ]
```

Are you sure that this isn't an issue with your machine's network (or the connection to graph.requarks.io)?

You can try this out btw your self via `nix-build nixos/tests/wiki-js.nix -A driverInteractive` (then `./result/bin/nixos-test-driver` and `start_all()`).

The python command above stems from the test script. You can evaluate that via `nix-instantiate nixos/tests/wiki-js.nix -A testScript --eval|jq -r`.
