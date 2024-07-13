From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strip NuGet.org signatures from downloaded nupkg files
Date: Sat, 13 Jul 2024 12:25:55 +0000
Message-ID: <326345.c2226883303@nixpkgs.nixlore.dev>
In-Reply-To: <326345@nixpkgs.nixlore.dev>
References: <326345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326345#issuecomment-2226883303
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I'm not all that familiar with content-addressed nix, so I think I slightly misunderstood how problems relate to each other.

I'll try to explain the problem I've been trying to fix in some more detail:

- you have a package with a PackageReference to `Foo` in the .csproj
- nuget.config has two sources defined: `A` and `B` 
- both `A` and `B` contain the same version of `Foo`, but the actual .nupkg files differ (due to the signature?)

In this situation `dotnet restore` during `fetch-deps` will non-deterministically (see e.g. https://github.com/dotnet/source-build/issues/4206) use the package from either `A` or `B`, so the unpacked package in `$NUGET_PACKAGES` may vary.

`nuget-to-nix` looks at `$NUGET_PACKAGES` and tries to write a `fetchNuget` for each one.  Even though it has the .nupkg for `Foo`, and knows which source it came from, it still has to attempt to download the package from each source, and use the first one (deterministically) that contains it.

If we could make `fetchNupkg` output source-independent (perhaps by just removing the signature?), we could make it a fixed-output derivation.  Then `nuget-to-nix` would need to determine the fixed-output hash, but it could do so with the .nupkg from `$NUGET_PACKAGES`.  It would likely still need to check which sources contain the package in order to write the url/mirror list, but it wouldn't have to download anything.

I guess this is more complex than what you were thinking, but it should also solve the CA problem.
