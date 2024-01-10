From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: set the nixos version suffix to a fixed value
Date: Wed, 10 Jan 2024 16:22:10 +0000
Message-ID: <280015.rc1447619058@nixpkgs.nixlore.dev>
In-Reply-To: <280015.patch.84d1c5301d1e@nixpkgs.nixlore.dev>
References: <280015@nixpkgs.nixlore.dev> <280015.patch.84d1c5301d1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280015#discussion_r1447619058
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
> @@ -17,7 +17,10 @@ in
>        # for external modules that test with e.g. testers.nixosTest and rely on that
>        # version number.
>        config.system.nixos.revision = mkForce "constant-nixos-revision";
> -    }
>  
> +      # Avoid getting different hashes for test runs between classical nix and flake-enabled nix.
> +      # For flakes, lib.trivial.versionSuffix gets overridden in flake-version-info.nix.
> +      config.system.nixos.versionSuffix = mkForce "-vm-test";

For third party users of the test framework, I believe it would be good to preserve the distinction between stable and unstable NixOS, and their relative ordering. It improves the precision of version-based conditionals by a factor of two. (Well, reduce the imprecision)
Currently the PR proposes
```
nix-repl> lib.sort (lib.flip lib.versionAtLeast) ["1" "2" "23.11pre1234" "23.11beta1234" "23.11.1234" "23.11-vm-test"]  
[ "1" "2" "23.11pre1234" "23.11beta1234" "23.11-vm-test" "23.11.1234" ]
          ^nixos-unstable  ^after branch-off  ^surprise  ^release
```

This can be achieved by making the options more granular, e.g. adding options for the "separator" which reflects the release status, and the remainder of the version ("patch"?).
For instance we could do `cd nixpkgs; echo rolling >.status`, and NixOS and/or lib could read `.status` instead of hardcoding those strings in the release process.

Info taken from the [release wiki: Branch Off](https://nixos.github.io/release-wiki/Branch-Off.html#on-the-release-branch), which is kept up to date by the release managers (and sometimes others).
