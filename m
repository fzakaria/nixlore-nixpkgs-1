From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 19:30:15 +0000
Message-ID: <363439.c2532686098@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2532686098
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm converting this back to a draft because I've added 6693d97cf5959490e46b5a7f6eea4f871e299867, which is meant to mark the nuget packages as insecure along with the corresponding SDK.
> 
> It does this by requiring evaluation of the SDK, which means:
> 
> - the package derivations don't have to change
> - permitting the sdk is enough to allow all the packages
> 
> Edit: this could be a separate PR, but it seems closely related, so I put it here for now.

Interesting solution, wouldn't have thought of it myself!

> `builtins.seq finalAttrs.finalPackage.drvPath`  is how it accomplishes this.  It's a little unusual, which makes me slightly nervous, but so far it seems to work.  I tried making an actual separate pseudo-package for this purpose and adding it to buildInputs, but that results in the derivations changing for no good reason.

It is indeed unusual and I think it might be confusing for the maintainers of other packages that now only reference `packages` or `targetPackages` from an SDK due to the other PR, but that's something we can "hide" behind a helper later on if it gets confusing.
