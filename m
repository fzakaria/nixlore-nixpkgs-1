From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 15:24:00 +0000
Message-ID: <296134.c2040081633@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040081633
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It does use them, there are projects in nixpkgs that have non-standard feeds, e.g.:
> 
> That's true, but there may still be issues with authentication or packageSourceMapping. In the config example above, it will look for `Akka.Persistence.PostgreSql` in all of the sources in order, and use the first one it finds. That may not always be desired.

True, I thought we were using some nuget command to get the source but we instead just bruteforce it.
Maybe convert nuget-to-nix into a C# program that uses Nuget packages to find the source for a given package? I could work on this if you all agree
That way we wouldn't be re-implementing nuget logic and would use the same packages that `dotnet nuget` uses.
