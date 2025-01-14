From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow overriding duplicates in DLL dependencies at dotnet-sdk-setup-hook.sh
Date: Tue, 14 Jan 2025 13:50:22 +0000
Message-ID: <373492.c2589973124@nixpkgs.nixlore.dev>
In-Reply-To: <373492@nixpkgs.nixlore.dev>
References: <373492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373492#issuecomment-2589973124
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that you're building with packages (i.e. `dotnet-sdk.packages/targetPackages` that aren't available at restore time.  So you either need to (a) make those packages available restore time, or (b) stop including them at build time.

For (a), `configureNuGet` is generally how they would be made available during `fetch-deps`.  I'd like to know more about your problems with `fetch-deps`, but if they can't be fixed, maybe you can configure `nuget.config`, `$NUGET_FALLBACK_PACKAGES`, etc. in such a way that it uses those packages from nixpkgs instead of nuget.  Then they won't end up in deps.json.

For (b), you should be able to override the SDK to make `packages` and `targetPackages` empty.  This is more of a hack IMO, and will tie `deps.json` to a specific runtime version.

P.S.

> I'm maintaining a big private nix-based monorepository with numerous .NET packages built by buildDotnetModule.

If there's anything peculiar about your setup (i.e. not covered by existing packages in nixpkgs), maybe we can get some tests in to help us avoid breakage in the future?  Also you might be interested in https://matrix.to/#/#dotnet:nixos.org.
