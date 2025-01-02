From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve lib.compareLists documentation
Date: Thu, 02 Jan 2025 20:30:29 +0000
Message-ID: <368360.rc1901237352@nixpkgs.nixlore.dev>
In-Reply-To: <368360.patch.477b98b2a986@nixpkgs.nixlore.dev>
References: <368360@nixpkgs.nixlore.dev> <368360.patch.477b98b2a986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368360#discussion_r1901237352
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1330,35 +1330,47 @@ rec {
>            pairs);
>  
>    /**
> -    Compare two lists element-by-element.
> +    Compare two lists element-by-element with a comparison function `cmp`.
> +
> +    List elements are compared in order, the first non-equal pair of elements determines the result.

Let's be explicit

```suggestion
    List elements are compared in order, the first non-equal pair of elements determines the result, which is expressed as an integer:
    - `-1` if the first element of the first unequal pair is less
    - `1` if the first element of the first unequal pair is greater
    - `0` if all elements are equal
```
