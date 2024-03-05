From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Tue, 05 Mar 2024 09:07:39 +0000
Message-ID: <292310.rc1512418050@nixpkgs.nixlore.dev>
In-Reply-To: <292310.rc1510181607@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.rc1510181607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1512418050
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

Ok. I just tried. Works, but only beeing very accurate with exactly 4 spaces of indentation. 

Most people will have their tab on 2 spaces which increases the error potential.

I'm afraid that this convention is very brittle and leads to a lot of rendering problems when people put 0-3 spaces in front. (Which is also very hard to see as whitespace is invisible)

The syntax of the definition list is confusing enough for most, adding these special indentation rules or causing rendering issues is not really what I'm aiming for.
