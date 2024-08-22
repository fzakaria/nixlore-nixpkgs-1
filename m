From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add `testFilters` arg
Date: Thu, 22 Aug 2024 17:55:51 +0000
Message-ID: <336571.c2305329329@nixpkgs.nixlore.dev>
In-Reply-To: <336571@nixpkgs.nixlore.dev>
References: <336571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336571#issuecomment-2305329329
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean, the disabled tests part exist in other languages' modules, [...]
> 
> I don't like the way the current `disabledTests` works because it's restricted to test names and doesn't let you use other factors but it's too late to change now.

Scanning through the docs:

> For `pytestCheckHook` these are conveniently exposed as `disabledTests` and `disabledTestPaths`

Python seems to be not much more powerful, expecting just test fn names. This is the only other instance of `"disabledTests"` I can find on the [ref manual](https://nixos.org/manual/nixpkgs/unstable)

[Searching `pkgs/`](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+disabledTests+path%3Apkgs+NOT+path%3Apython+NOT+python+NOT+dotnet&type=code) for non-dotnet and non-python files that have a `disabledTests` only brings up 10 results, most of which are defining and implementing disabledTests themselves within the package.

I did fine [one example](https://github.com/NixOS/nixpkgs/blob/c33918d57ccb75f511dd363588b5880e489549af/pkgs/tools/filesystems/garage/default.nix#L72) for `buildRustPackage` though.

> I do think it would be good to document the implicit combination of expressions with &.

Agreed, I'll update the inline docs and I'll also update the ref manual, which I originally neglected.
