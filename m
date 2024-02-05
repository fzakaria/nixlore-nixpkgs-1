From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 05 Feb 2024 12:42:48 +0000
Message-ID: <286134.c1926913987@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1926913987
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd still leave at least a top-level dotnet-sdk, since it may be useful for some ad-hoc usages (ie. with nix run)

Agreed.  I'll put some of those back in, but avoid using them in other packages.

> See https://learn.microsoft.com/en-us/dotnet/core/distribution-packaging - I don't think it's awkward, and the current layout aligns with what's recommended by Microsoft

I'm not sure what you mean here, exactly.  Are you referencing what I said about aspnetcore being awkward?  By 'current' do you mean what's in nixpkgs, or in this PR?


I do have a couple of thoughts related to what's in that doc...

- Should we use e.g. `dotnet-sdk` instead of just `sdk`, even when in `dotnetPackages_[version]`?  It feels like repeating yourself, but it could be advantageous when using scopes.

- They use major and minor versions everywhere.  Should we do that instead of just major?  My instinct is to carry on with major only, until we have a reason to provide multiple minor versions.
