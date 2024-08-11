From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sst: init at 0.0.246
Date: Sun, 11 Aug 2024 09:36:00 +0000
Message-ID: <300478.c2282696052@nixpkgs.nixlore.dev>
In-Reply-To: <300478@nixpkgs.nixlore.dev>
References: <300478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300478#issuecomment-2282696052
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this! I am new to nix but I need sst-ion working, so I am trying to get my hands dirty.
I have run your code locally and it worked better than I expected. 

I changed `version` to `0.1.90` (latest ATM).

```haskell
$ sst version
0.1.90

$ sst init --verbose
time=2024-08-11T11:21:27.435+02:00 level=INFO msg="checking for pulumi" path=/home/zvictor/.config/sst/bin/pulumi
time=2024-08-11T11:21:27.622+02:00 level=INFO msg="checking for bun" path=/home/zvictor/.config/sst/bin/bun

   ███████╗███████╗████████╗
   ██╔════╝██╔════╝╚══██╔══╝
   ███████╗███████╗   ██║
   ╚════██║╚════██║   ██║
   ███████║███████║   ██║
   ╚══════╝╚══════╝   ╚═╝

>  No frontend detected. This will...
   - use the vanilla template
   - create an sst.config.ts

✓  Template: vanilla

✓  Using: aws

time=2024-08-11T11:21:34.248+02:00 level=INFO msg="creating project" name=tmp
time=2024-08-11T11:21:34.249+02:00 level=INFO msg="copying template" path=templates/vanilla/files/sst.config.ts
⠋  Installing providers...time=2024-08-11T11:21:34.249+02:00 level=INFO msg="esbuild building"
time=2024-08-11T11:21:34.254+02:00 level=INFO msg="esbuild built" outfile=/tmp/.sst/eval/eval-1723368094249.mjs
time=2024-08-11T11:21:34.254+02:00 level=INFO msg="evaluating config"
time=2024-08-11T11:21:34.254+02:00 level=INFO msg="config evaluated"
time=2024-08-11T11:21:34.255+02:00 level=ERROR msg="exited with error" err="Error evaluating config: exec: \"node\": executable file not found in $PATH\n"
×  Unexpected error occurred. Please check the logs or run with --verbose for more details.

$ nix-shell -p nodejs

[nix-shell:/tmp/xxx]$ sst init --verbose
time=2024-08-11T11:22:52.035+02:00 level=INFO msg="checking for pulumi" path=/home/zvictor/.config/sst/bin/pulumi
time=2024-08-11T11:22:52.218+02:00 level=INFO msg="checking for bun" path=/home/zvictor/.config/sst/bin/bun

   ███████╗███████╗████████╗
   ██╔════╝██╔════╝╚══██╔══╝
   ███████╗███████╗   ██║
   ╚════██║╚════██║   ██║
   ███████║███████║   ██║
   ╚══════╝╚══════╝   ╚═╝

>  No frontend detected. This will...
   - use the vanilla template
   - create an sst.config.ts

✓  Template: vanilla

✓  Using: aws

time=2024-08-11T11:22:55.851+02:00 level=INFO msg="creating project" name=xxx
time=2024-08-11T11:22:55.851+02:00 level=INFO msg="copying template" path=templates/vanilla/files/sst.config.ts
⠋  Installing providers...time=2024-08-11T11:22:55.852+02:00 level=INFO msg="esbuild building"
time=2024-08-11T11:22:55.865+02:00 level=INFO msg="esbuild built" outfile=/tmp/xxx/.sst/eval/eval-1723368175852.mjs
time=2024-08-11T11:22:55.865+02:00 level=INFO msg="evaluating config"
⠹  Installing providers...time=2024-08-11T11:22:56.085+02:00 level=INFO msg="config evaluated"
time=2024-08-11T11:22:56.086+02:00 level=INFO msg="installing platform"
time=2024-08-11T11:22:56.092+02:00 level=INFO msg="installing deps"
time=2024-08-11T11:22:56.092+02:00 level=INFO msg="writing package.json"
time=2024-08-11T11:22:56.092+02:00 level=INFO msg="adding dependency" name=aws
time=2024-08-11T11:22:56.092+02:00 level=INFO msg="fetching deps"
⠴  Installing providers...time=2024-08-11T11:23:07.437+02:00 level=INFO msg="writing types"
✓  Done 🎉


[nix-shell:/tmp/xxx]$ sst dev --verbose
time=2024-08-11T11:23:19.279+02:00 level=INFO msg="checking for pulumi" path=/home/zvictor/.config/sst/bin/pulumi
time=2024-08-11T11:23:19.523+02:00 level=INFO msg="checking for bun" path=/home/zvictor/.config/sst/bin/bun
time=2024-08-11T11:23:19.523+02:00 level=INFO msg=args args=[] length=0
time=2024-08-11T11:23:19.523+02:00 level=INFO msg="no existing server found, starting new one"
time=2024-08-11T11:23:19.524+02:00 level=INFO msg="waiting for server to start"
time=2024-08-11T11:23:19.539+02:00 level=INFO msg="checking for pulumi" path=/home/zvictor/.config/sst/bin/pulumi
time=2024-08-11T11:23:19.719+02:00 level=INFO msg="checking for bun" path=/home/zvictor/.config/sst/bin/bun
time=2024-08-11T11:23:19.719+02:00 level=INFO msg="initializing project" version=0.1.90
time=2024-08-11T11:23:19.719+02:00 level=INFO msg="esbuild building"
time=2024-08-11T11:23:19.722+02:00 level=INFO msg="esbuild built" outfile=/tmp/xxx/.sst/eval/eval-1723368199719.mjs
time=2024-08-11T11:23:19.722+02:00 level=INFO msg="evaluating config"
time=2024-08-11T11:23:19.768+02:00 level=INFO msg="config evaluated"
time=2024-08-11T11:23:19.768+02:00 level=INFO msg="checking platform"
time=2024-08-11T11:23:19.770+02:00 level=INFO msg="credentials found"
time=2024-08-11T11:23:19.770+02:00 level=INFO msg="fetching bootstrap"
time=2024-08-11T11:23:20.544+02:00 level=INFO msg="found existing bootstrap" data="{\"version\":1,\"asset\":\"sst-asset-bmevmssbhhhw\",\"state\":\"sst-state-bmevmssbhhhw\"}"
time=2024-08-11T11:23:20.544+02:00 level=INFO msg="loaded config" app=xxx stage=zvictor
time=2024-08-11T11:23:20.545+02:00 level=INFO msg=server addr=0.0.0.0:13557
time=2024-08-11T11:23:20.545+02:00 level=INFO msg=subscribed type=*aws.FunctionInvokedEvent
time=2024-08-11T11:23:20.545+02:00 level=INFO msg=subscribed type=*aws.FunctionResponseEvent
time=2024-08-11T11:23:20.546+02:00 level=INFO msg=subscribed type=*aws.FunctionErrorEvent
time=2024-08-11T11:23:20.546+02:00 level=INFO msg=subscribed type=*aws.FunctionLogEvent
time=2024-08-11T11:23:20.546+02:00 level=INFO msg=subscribed type=*project.StackEvent
time=2024-08-11T11:23:20.545+02:00 level=INFO msg="credentials found"
time=2024-08-11T11:23:20.546+02:00 level=INFO msg="getting endpoint"
time=2024-08-11T11:23:21.056+02:00 level=INFO msg="found endpoint endpoint" url="wss://a1tr92qv5ictxi.iot.us-east-2.amazonaws.com/mqtt?X-Amz-Expires=86400"
time=2024-08-11T11:23:21.056+02:00 level=INFO msg="signed request" url="wss://a1tr92qv5ictxi.iot.us-east-2.amazonaws.com/mqtt?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA5HLDOTY26WTTORBY%2F20240811%2Fus-east-2%2Fiotdevicegateway%2Faws4_request&X-Amz-Date=20240811T092320Z&X-Amz-Expires=86400&X-Amz-SignedHeaders=host&X-Amz-Signature=6e8c9d61dd5ee78dcab9d21a06ebbe5c9aeb069687676b06e742dcda1465c7f9"
time=2024-08-11T11:23:21.904+02:00 level=INFO msg="mqtt connected"
time=2024-08-11T11:23:22.058+02:00 level=INFO msg=subscribed type=*project.StackEvent
time=2024-08-11T11:23:22.058+02:00 level=INFO msg=subscribed type=*watcher.FileChangedEvent
time=2024-08-11T11:23:22.373+02:00 level=INFO msg="connected to iot"
time=2024-08-11T11:23:22.374+02:00 level=INFO msg=watching path=/tmp/xxx
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed addr=127.0.0.1:57604
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*aws.FunctionInvokedEvent
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*aws.FunctionResponseEvent
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*aws.FunctionErrorEvent
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*aws.FunctionLogEvent
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*project.StackEvent
time=2024-08-11T11:23:22.441+02:00 level=INFO msg="got server stream"
time=2024-08-11T11:23:22.441+02:00 level=INFO msg=subscribed type=*aws.FunctionBuildEvent
SST ❍ ion 0.1.90  ready!

➜  App:        xxx
   Stage:      zvictor
   Console:    https://console.sst.dev/local/xxx/zvictor

time=2024-08-11T11:23:22.680+02:00 level=INFO msg=subscribed type=*watcher.FileChangedEvent
time=2024-08-11T11:23:22.680+02:00 level=INFO msg=subscribed type=*server.DeployRequestedEvent
time=2024-08-11T11:23:22.680+02:00 level=INFO msg=subscribed type=*project.StackEvent
time=2024-08-11T11:23:22.680+02:00 level=INFO msg="running stack command" cmd=up
time=2024-08-11T11:23:22.680+02:00 level=INFO msg=publishing type=*project.StackEvent
time=2024-08-11T11:23:22.680+02:00 level=INFO msg="INFO locking app=xxx stage=zvictor"
time=2024-08-11T11:23:22.680+02:00 level=INFO msg="INFO getting data key=lock app=xxx stage=zvictor"
~  Deploying

time=2024-08-11T11:23:23.257+02:00 level=INFO msg="waiting for file changes"
```

Thoughts:
* The same dependency hashes worked in the new version. Weird, no?
* There was no issue with the bun or pulumi binaries. What other commands should I try?
* Should `node` be a declared dependency? (Idk nix recommended way to handle that)
