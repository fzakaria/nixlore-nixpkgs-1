From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Fri, 07 Nov 2025 00:38:57 +0000
Message-ID: <327651.c3499977198@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-3499977198
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for necro, I was really hoping the weird bug would magically solve itself and I wouldn't have to bisect all of Nixpkgs. But it didn't and I'm finally here.
Something in https://github.com/NixOS/nixpkgs/pull/327651/commits/d3ca5027fabc6f3c8df7849fcbb7afaa3903c17b caused my `<Move/>`s *within the project output directory* to fail with MSB3677 re: read-only... and only when passing in `dotnet-sdk = nixpkgs24_05.dotnet-sdk_6;`. Before, my whole expression including .NET 8 and .NET 6 was drawn from Nixpkgs 24.05, and I was plugging in .NET 5 from 22.11 without issue.
I noticed you added `-p:OverwriteReadOnlyFiles=true` when invoking `dotnet build` so I tried that (since my expression overrides `buildPhase` and invokes `dotnet build` directly), but it didn't work, nor did `export MSBUILDALWAYSOVERWRITEREADONLYFILES=1`.
These files are assemblies created during MSBuild's execution. Do you know why it would suddenly be creating them read-only?

edit: I patched in `OverwriteReadOnlyFiles="true"` and .NET 6 is now working, but .NET 5 is still failing with `Unable to load the service index for source https://api.nuget.org/v3/index.json` during `dotnetConfigureHook`. I copied in the `--source` like it used to have but then building fails with `error CS0518: Predefined type 'System.String' is not defined or imported`. Is there a better way to build old projects with the old SDKs but current Nix infrastructure?
