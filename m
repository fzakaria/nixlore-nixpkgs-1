From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Wed, 24 Jul 2024 17:27:04 +0000
Message-ID: <315411.rc1690183681@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1690161175@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1690161175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1690183681
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,29 @@ rec {
> [...]
> +
> +    Type: trim :: string -> string
> +
> +    Example:
> +      trim "   hello, world!   "
> +      => "hello, world!"
> +  */
> +  trim = s:

We could have a configurable `trim'`:

```nix
trim = trim' {
  start = true;
  end = true;
};

trim' =
  {
    start ? false,
    end ? false,
    ... # forward compatible
  }:
  s:
  # implementation
```

With this approach idk whether or not having `trimStart` and `trimEnd` has any value, since the configurable version can be used.

Not sure if it's better to have `start` and `end` arguments default to true or false though?
