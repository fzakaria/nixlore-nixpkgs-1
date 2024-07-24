From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 24 Jul 2024 13:29:11 +0000
Message-ID: <327651.c2247940023@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2247940023
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the description to match the latest version.  Now we:

- point `$NUGET_FALLBACK_PACKAGES` at the dependencies

We also unconditionally:

- create a 'stub' source and add it to `nuget.config`

In theory this would be optional if all dependencies were locked, but that's rare enough that I'm not sure it makes sense for it to be configurable yet.

If `linkNugetPackages` is set, we:

- link all `$NUGET_FALLBACK_PACKAGES` into `$NUGET_PACKAGES`

This is required to work around upstream bugs like https://github.com/tunnelvisionlabs/ReferenceAssemblyAnnotator/issues/94

If `installable` is passed to `mkNugetDeps`, we:

-  make full .nupkg files in the source instead of stubs.

This is required for `dotnet tool install`, because it can only install from the .nupkg, and not from an installed package.  It's also required for some VMR dependencies.
