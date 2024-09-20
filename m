From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: add packages.lock.json support
Date: Fri, 20 Sep 2024 01:33:31 +0000
Message-ID: <342670.c2362534097@nixpkgs.nixlore.dev>
In-Reply-To: <342670@nixpkgs.nixlore.dev>
References: <342670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342670#issuecomment-2362534097
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the ping, philiptaron. I wanted to include a test case for this

I'm still looking in to a way to automatically grab the `packages.lock.json` files. I think we could have `useNuGetLock` be a boolean, and when toggled true, scan the selected project for its dependencies, grab all of the lock files, and build up the NuGet store. The `Microsoft.Build` package appears to work and allows querying that kind of information. I'll work on a POC for that next. I could leave nugetLockFile and just have a script fill out that info.

```nix
nugetLockFile = fromJSON readFile (runCommand "lockfile-discovery" { inherit projectFile; } ``
  ${dotnet-build-helper}/bin/dotnet-build-helper --lock-files --format=json --project-path="$projectFile" >$out
``);
```
