From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 10:57:25 +0000
Message-ID: <318647.c2180392544@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2180392544
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can't see any flags around using dotnet publish instead of dotnet build. I have a feeling that wouldn't work well with nix's architecture?
> 
> `dotnet publish` is the "indented" way to prepare an application for deployment. I don't know the specifics. Some differences between `dotnet publish` and `dotnet build` include defaulting to `Release` instead of `Debug` and some additional arguments.
> 
> We use `--self-contained true` which will include the runtime in the output. This means that anyone installing the application doesn't need to also install the runtime. It does require setting a runtime identifier like `linux-x64` (or `--use-current-runtime`) so that the build system knows what runtime to put in the output.
> 
> `-p:PublishReadyToRun=true` and `-p:PublishSingleFile=true` are also pretty great, the former enables ReadyToRun which is a variation of AOT for better startup performance, while the latter will bundle everything into one file (plus dbg symbols).

While I can see how it would be useful for appimages and maybe other distros, a lot of that stuff probably isn't what we want on nix, because we want to use the dotnet runtime that already exists in the nix store, rather than bundling it again in the package. Maybe some @NixOS/dotnet gurus can point us in the right direction?
