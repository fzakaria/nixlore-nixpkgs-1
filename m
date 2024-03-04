From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Mon, 04 Mar 2024 16:13:16 +0000
Message-ID: <292310.rc1511418085@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510181607@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510181607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1511418085
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    `pred`
> +
> +    : Predicate that needs to succeed, otherwise `msg` is thrown
> +
> +    `msg`
> +
> +    : Message to throw in case `pred` fails

It seems this doesn't work with definition list. It causes the whole thing to be an ordered list and overrides the definition list behavior.

![image](https://github.com/NixOS/nixpkgs/assets/50398876/dea59142-6917-4f7f-a73d-aecccf8e4bf1)

We can work around this by escaping the dot with `1\.` syntax.

But typing this kinda feels strange especially widely adopting this in all our comments


```nix

    # Inputs

    1\. `name`
    
    : The name of the variable the user entered `val` into, for inclusion in the error message
    
    2\. `val`
    
    : The value of what the user provided, to be compared against the values in `xs`
    
    3\. `xs`
    
    : The list of valid values

```
