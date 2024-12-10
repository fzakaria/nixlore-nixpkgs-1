From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.types: chore use consistent payload form
Date: Tue, 10 Dec 2024 21:40:54 +0000
Message-ID: <363565.c2532950341@nixpkgs.nixlore.dev>
In-Reply-To: <363565@nixpkgs.nixlore.dev>
References: <363565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363565#issuecomment-2532950341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PerchunPak Thanks for reaching out, we were thinking of that exact piece of code when discussing this PR! Since `.payload` is internal (for now), I don't recommend relying on it. Instead you can use this to merge types:
```
mergeEnums = a: b: a.typeMerge b.functor;
```

While `.typeMerge` and `.functor` are also somewhat internal, they can be expected to stay more stable.
