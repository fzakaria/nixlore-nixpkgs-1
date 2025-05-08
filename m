From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Thu, 08 May 2025 15:29:54 +0000
Message-ID: <405282.c2863465693@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2863465693
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd say this is an issue with your own packages, not `combinePackages`. You should be wrapping them the same way they are in nixpkgs.
> 
> OK, valid argument, but could you provide some example how to do that?
> It's not clear at all to me how to provide a URL such like https://dotnetcli.azureedge.net/dotnet/Sdk/9.0.203/dotnet-sdk-9.0.203-osx-x64.tar.gz and build a proper nixpkgs-like SDK with nix-support folder etc.
> Unless I'm wrong, simple `override` is not nearly enough for it.

You could use `callPackage` to load the `pkgs/development/compilers/dotnet/wrapper.nix` and then pass `"sdk" unwrapped` to it.

Ideally you should also be calling `pkgs/development/compilers/dotnet/build-dotnet.nix` to create an unwrapped .NET SDK/runtime because you haven't updated any of the embedded packages like `Microsoft.DotNet.AppHost` and etc. which will cause issues should you try to use it for packaging anything else.

I recommend you take a look at how the current binary-based SDKs are packaged and just replicate them on your side:
https://github.com/NixOS/nixpkgs/blob/2ba0dcad2e10bd821f639b2de38db094a33a6399/pkgs/development/compilers/dotnet/default.nix#L27-L46
