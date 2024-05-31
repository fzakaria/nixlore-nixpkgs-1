From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 09:43:01 +0000
Message-ID: <270372.c2141626090@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2141626090
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've added an update script based on others, but the last line fails:
> 
> > cp: cannot stat '/tmp/deps-nexus-mods-app-4mor2K/home/.nuget/packages/*': No such file or directory
> 
> Does anyone know how to fix it?

I get that error, but `package.nix` was updated successfully...

Therefore the error must be something being run _after_ updating `package.nix`.

EDIT:

I added some extra prints to see what's going on:

```

$ ./pkgs/by-name/ne/nexus-mods-app/update.bash
---New version is 0.5
---Old version is 0.4.1
---Finished running update-source-version---
Will write lockfile to /home/matt/nixpkgs/pkgs/by-name/ne/nexus-mods-app/deps.nix
Restoring project...
An issue was encountered verifying workloads. For more information, run "dotnet workload update".
Cannot find a manifest file.
For a list of locations searched, specify the "-d" option before the tool name.
No tools were restored.
cp: cannot stat '/tmp/deps-nexus-mods-app-NUngEi/home/.nuget/packages/*': No such file or directory
```

It's the `nix-build --attr "$package".fetch-deps --no-out-link` command at the end that's having issues.
