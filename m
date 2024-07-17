From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Wed, 17 Jul 2024 17:07:05 +0000
Message-ID: <327651.c2233787809@nixpkgs.nixlore.dev>
In-Reply-To: <327651@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#issuecomment-2233787809
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe if we keep only the nuspec file in there we could somehow hack the restore algo into supporting it, but I don't know how I feel about it, feels a bit flaky.

I'll do some more testing around this.  What's in here right now might not be required for all packages.  We could possibly allow multiple options (best first):

1. add all dependency package dirs to `fallbackPackageFolders` in nuget.config
2. create `NUGET_FALLBACK_PACKAGES` with symlinks to dependencies
3. create `NUGET_PACKAGES` with symlinks to dependencies
4. do (3) and also add a package source with all the dependencies .nupkgs (pretty much what this PR currently does)

> maybe source and packages should be separate outputs?

One problem with this is that it obfuscates runtime deps, unless we make the .nupkgs uncompressed, or extract the dependencies.
