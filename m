From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Tue, 28 May 2024 20:22:38 +0000
Message-ID: <315411.rc1617850172@nixpkgs.nixlore.dev>
In-Reply-To: <315411.rc1617812258@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.rc1617812258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1617850172
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -158,6 +158,24 @@ rec {
> [...]
> +      trim "   hello   "
> +      => "hello"
> +  */
> +  trim = s:
> +    let
> +      res = match "[[:space:]]*(.*[^[:space:]])[[:space:]]*" s;
> +    in
> +      optionalString (res != null) (head res);

Is [this](https://github.com/MattSturgeon/nixpkgs/blob/33c44db05681de8b4a4d3eaaaa0fda4163076a69/lib/strings.nix#L175-L181) adequate or would you prefer something different?

```nix
trim = s:
  let
    # This regex matches leading whitespace and trailing whitespace,
    # and captures a group that ends in a non-whitespace character.
    res = match "[[:space:]]*(.*[^[:space:]])[[:space:]]*" s;
  in
    # If the string was empty or entirely whitespace,
    # then the regex would not match and `res` will be `null`.
    # Otherwise, `res` is a singleton list containing the captured group.
    optionalString (res != null) (head res);
```
