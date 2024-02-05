From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: treewide: dotnet reorg: dotnet-sdk -> dotnet
Date: Mon, 05 Feb 2024 14:42:00 +0000
Message-ID: <286134.c1927157874@nixpkgs.nixlore.dev>
In-Reply-To: <286134@nixpkgs.nixlore.dev>
References: <286134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286134#issuecomment-1927157874
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > See https://learn.microsoft.com/en-us/dotnet/core/distribution-packaging - I don't think it's awkward, and the current layout aligns with what's recommended by Microsoft
> 
> 
> 
> I'm not sure what you mean here, exactly.  Are you referencing what I said about aspnetcore being awkward?  By 'current' do you mean what's in nixpkgs, or in this PR?
> 

I was referring to your comment about using aspnetcore runtime being awkward - the current setup we have is pretty alright I think, and we should leave it as is.

> I do have a couple of thoughts related to what's in that doc...
> 
> 
> 
> - Should we use e.g. `dotnet-sdk` instead of just `sdk`, even when in `dotnetPackages_[version]`?  It feels like repeating yourself, but it could be advantageous when using scopes.
> 
I agree, it feels like repeating yourself. I don't think better naming in scopes is enough of an advantage.

> 
> - They use major and minor versions everywhere.  Should we do that instead of just major?  My instinct is to carry on with major only, until we have a reason to provide multiple minor versions.

I'd stick with major only, and add a minor version when there'll be a need for it.
