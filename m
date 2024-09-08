From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sun, 08 Sep 2024 00:50:34 +0000
Message-ID: <331150.c2336499030@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2336499030
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the one in `build/` is being patched, but not the one in `builtTransitive/`.

Ah thanks for the hint, patching both files resolves the issue.

> I thought the patch was meant to fix a build failure?

No, it fixes some targets not being published when `dotnet publish --no-build` is used. When the target is missing, the app builds fine but crashes at runtime.

> No output and no error code.

Yes, the app seems to mostly be silent in stderr, but does print logs to  `~/.local/state/NexusMods.App/Logs/nexusmods.app.main.current.log`.



> don't think I'd bother trying to apply a patch meant for the source repo to the contents of the nupkg. I'd probably script the translations, or at least adapt the patch. If you have to apply it in two places, it'll get even uglier.

True. I'll clean it up before pushing to this branch. As a quick and dirty test locally, I literally did `cp -f {build,buildTransitive}/AvaloniaBuildTasks.targets` in `postPatch`... :see_no_evil: 

~~Generating a patch against the nuget archive should be fine, right? Or maybe `substituteInPlace` is more appropriate?~~ I'll do the latter.
