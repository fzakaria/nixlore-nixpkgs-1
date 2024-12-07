From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove uneccessary uses of dotnetCorePackages.combinePackages
Date: Sat, 07 Dec 2024 22:16:54 +0000
Message-ID: <362431.c2525326960@nixpkgs.nixlore.dev>
In-Reply-To: <362431@nixpkgs.nixlore.dev>
References: <362431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362431#issuecomment-2525326960
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, if we do this, surely the right thing to do would be to backport it to 24.11.

I mean, whether we like it or not, those are unsupported and possibly vulnerable. If we marked the SDK and runtime as vulnerable, all of its packages should be vulnerable as well. And since the EOL of .NET 6 and 7 got backported, this marking as vulnerable should as well.
 
> Edit: thinking out loud, maybe we could look into periodically pulling vulnerabilities from nuget and applying them via fetchNupkg overrides.

This would be a nice addition, however we must consider the impact this mass scraping would generate on the NuGet folks considering their known vulnerabilities endpoint works per package, so we'd need to call it possibly thousands of times. If we decide to move forward with this, it'd be nice to open a heads up issue on their repo.
