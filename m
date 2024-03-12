From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Tue, 12 Mar 2024 01:37:13 +0000
Message-ID: <293835.r1929937012@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#pullrequestreview-1929937012
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The one case where this doesn't work is when you have the same symbol in multiple sub-libraries, such as `lib.{path,lists,strings}.hasPrefix` or `lib.{lists,fileset}.toList`. But in such a case we can either be explicit by using the fully-qualified attribute, or if performance is very important one can do

```nix
let
  pathHasPrefix = lib.path.hasPrefix;
in
```

In general I would also like `lib` to move towards more qualification instead of having (almost) everything exposed under `lib.*`. So e.g. instead of `lib.attrNames`, use `lib.attrs.names`. This will remove a lot of potential conflicts in the `lib.*` namespace, but it will make the above issue a bit worse.

It would be great if we didn't have to worry about the performance of this, because then there wouldn't be a problem with having more qualified names.

In any case, for now this seems fine to me, though it would be great to also hear from @roberth, who introduced the `inherit` from lib pattern :)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
