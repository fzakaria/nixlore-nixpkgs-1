From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.hasPkgConfigModules: misc fixes
Date: Wed, 31 Jan 2024 09:44:57 +0000
Message-ID: <284652.rc1472559260@nixpkgs.nixlore.dev>
In-Reply-To: <284652.rc1469281732@nixpkgs.nixlore.dev>
References: <284652@nixpkgs.nixlore.dev> <284652.rc1469281732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284652#discussion_r1472559260
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
> @@ -30,18 +30,19 @@ runCommand testName {
>          }
>          package.meta;
>    } ''
> +    touch "$out"

`moduleNames` is required and `moduleNames = [ ];` doesn't seem like a mistake a person would write, so I'd be ok with a clean forall behavior (empty -> ok, no warning).

If you insist, perhaps the intent of the caller could be made explicit with a flag?

```nix
{
  moduleNames,
  # Enable to allow modulesNames = [ ], which then succeeds.
  allowEmpty ? false,
  # ... the other stuff
}:
throwIf (moduleNames == [] && !allowEmpty) "testers.hasPkgConfigModules: `moduleNames` is empty, so there's nothing to check. If this is intentional, e.g. the caller is generic code and an empty list is acceptable, then pass `allowEmpty = true;`."

if moduleNames == []
# Save a few instantiations by returning the same succeeding build
then pkgs.emptyFile
else
# ... do the thing
```

This way use cases like xorg and others are covered.
