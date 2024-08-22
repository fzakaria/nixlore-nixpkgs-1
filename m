From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:49:06 +0000
Message-ID: <336571.c2305318264@nixpkgs.nixlore.dev>
In-Reply-To: <336571@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#issuecomment-2305318264
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It'd be to make this compatible with any and all filters, given that the current solution could be achieved with concatStringSep "&" testFilters.

Is this not already compatible with all filters?

```
--filter "(FullyQualifiedName~UnitTest1&TestCategory=CategoryA)|Priority=1"
```

would be:

```
testFilters = [ "(FullyQualifiedName~UnitTest1&TestCategory=CategoryA)|Priority=1" ];
```

I do think it would be good to document the implicit combination of expressions with &.
