From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile,doc/build-helpers: assert destination without a leading slash
Date: Sun, 22 Sep 2024 09:16:21 +0000
Message-ID: <343595.rc1770306919@nixpkgs.nixlore.dev>
In-Reply-To: <343595.rc1770056028@nixpkgs.nixlore.dev>
References: <343595@nixpkgs.nixlore.dev> <343595.rc1770056028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343595#discussion_r1770306919
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -86,6 +86,10 @@ rec {
>      , preferLocalBuild ? true
>      , derivationArgs ? { }
>      }:
> +    assert lib.assertMsg (destination == "" || lib.hasPrefix "/" destination && destination != "/") ''
> +      destination must start with a /

I'm not sure if that wording might not be misleading here. Destination is always relative to its store path (by just setting `target=$out${lib.escapeShellArg destination}`).

Also I'd opt for stronger wording than "avoid". This isn't a lint for best practice but rather a way to catch malformed input at eval time rather than having the derivation fail to build.

I'm open for making the message more descriptive though, perhaps something like this (still not quite happy about bending the definition of "absolute" though)

```suggestion
      destination must be an absolute path, relative to the derivation's out path. Ensure that the path starts with a / and specifies at least the filename.
```
