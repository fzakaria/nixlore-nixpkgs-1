From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetModule buildInputs depend on dotnet runtime packages for every possible platform
Date: Sat, 21 Sep 2024 19:00:30 +0000
Message-ID: <337030.c2365288986@nixpkgs.nixlore.dev>
In-Reply-To: <337030@nixpkgs.nixlore.dev>
References: <337030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337030#issuecomment-2365288986
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if we start by making something like dotnet-sdk.packages.${targetPlatform.system}? We can map it using the same platforms we put in dotnetRuntimeIds.

I started working on this.  What I have so far is `dotnet-sdk.packages` provides only the packages for the sdk host/target platforms, but we also provide `dotnet-sdk.targetPackages.${rid}` to make all the others available for restore etc.

Unfortunately I've found that some downstream projects were depending on restoring packages for runtimes we aren't targeting.  For example, `ArchiSteamFarm` restores the `win-x64` runtime host (and several others) during build for `linux-x64`.

I'm going to take a look at fixing this in the projects, but I may have to add an escape hatch that brings in all the packages.
