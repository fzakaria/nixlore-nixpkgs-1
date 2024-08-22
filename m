From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:08:47 +0000
Message-ID: <336571.c2305248545@nixpkgs.nixlore.dev>
In-Reply-To: <336571@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#issuecomment-2305248545
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, given that test filters can be combined with boolean operators and parenthesis, I wonder what would the benefit of having this be an array have.

Wouldn't the better idea here to receive a string and then combine that with the disabled tests?

For example, how would the following filter look with this solution?
```
--filter "(FullyQualifiedName~UnitTest1&TestCategory=CategoryA)|Priority=1"
```


Another point to think about, aren't we adding way too many things into `buildDotnetModule` that are already covered by the existing `dotnet{Restore,Build,Publish,Test}Flags` arguments?
