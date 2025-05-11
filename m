From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Sun, 11 May 2025 19:10:54 +0000
Message-ID: <405282.c2870055658@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2870055658
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said - I don't plan to use those SDKs for anything else than interactive devShells. Override works well for this case and the only thing I need to maintain and update is a list of urls and hashes for each SDK which is nice.

You could just generate the respective nix files using the `update.sh` script though, it could be just as easy as running a single script passing the version you want to generate.

> - I'd like to try to properly package those SDK, but copying a bunch of stuff from nixpkgs that I don't fully understand is a bit too much. My current solution is not perfect, but at least I understand it :swear

You don't necessarily need to copy anything from nixpkgs into your repo, you can just `callPackage` from nixpkgs itself. Although I do understand the wish to understand what's being done. If that's what you're using it for then I don't mind, but I'd rather not expose a .NET internal so that people can do something that they really shouldn't.

I'd rather keep mkWrapper private, and if we want to expose anything, expose `update.sh` (as a package perhaps?) and `buildDotnetSdk` so that people can *properly* package any .NET SDK/runtime version they want.
