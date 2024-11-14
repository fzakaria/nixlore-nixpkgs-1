From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets: add `flattenAttrs` function
Date: Thu, 14 Nov 2024 02:27:41 +0000
Message-ID: <354874.rc1841475566@nixpkgs.nixlore.dev>
In-Reply-To: <354874.rc1838500552@nixpkgs.nixlore.dev>
References: <354874@nixpkgs.nixlore.dev> <354874.rc1838500552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354874#discussion_r1841475566
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -823,6 +823,57 @@ rec {
> [...]
> +    ```nix
> +    flattenAttrs { a.b.c.d = "e"; one.two.three.four.five = 6; foo.bar = null; }
> +    => { d = "e"; five = 6; bar = null; }
> +    ```
> +
> +    :::
> +  */
> +  flattenAttrs = attrs:

First question would be: *Should I convert this into a Draft, since this is incomplete and discussion is ongoing?*

I have some idea of what you are describing. Could you provide some pseudo-example of what that would like look like, such as `<function> <what-args> -> <expected-result>`? Some brief example of what you "envision" would be helpful to know how to orient the reimplementation.

I suppose what I am looking for here is some sort of direction from someone more experienced here in the ecosystem. I get that you understand the use case that I am trying to cover, having a useful function that covers this. This being to "scrap" the leading attribute names, and just extracted the very bottom layer name-value pairs. As discussed, it isn't that simple, as information is being discarded and the behaviour around that, as well as the expectations, must be configurable in some manner, whether through parameters or as various function offerings.

As far as incorporating something to fit that in `lib`, what suggestions do you have? Any at all. I have some ideas, but am eager to hear what some rough concept that fits in with existing trends. Particularly, since this is my first time contributing here and there is *some* complexity here requiring some decisions to be made. I am fine with scrapping it entirely and starting over. I am not attached to this. This could potentially be broken into more than one function, such as having a prime version to have slightly different behaviour, like with `mapAttrs` and `mapAttrs'`. That or having configurable parameters, such as accepting some sort of function to dictate the behavior or do filtering.

Thanks. I'll work with some variations in meantime.
