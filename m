From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 00:31:14 +0000
Message-ID: <343595.rc1769678070@nixpkgs.nixlore.dev>
In-Reply-To: <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.patch.6215daa52004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1769678070
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,10 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination == "" || lib.hasPrefix "/" destination && destination != "/") ''

Could also be written with our logical implication operator, which appears to be slightly more common for such asserts.

Not blocking.

```suggestion
    assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination && destination != "/")) ''
```

Or, if we want to be really fancy:

```suggestion
    assert lib.assertMsg (destination != "" -> (lib.hasPrefix "/" destination)) ''
      destination must start with / if provided
    '';
    assert lib.assertMsg (destination != "/") ''
      destination cannot be /
    '';
```
