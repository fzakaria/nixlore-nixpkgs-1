From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 17:09:36 +0000
Message-ID: <355271.rc1838481491@nixpkgs.nixlore.dev>
In-Reply-To: <355271.rc1838437992@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.rc1838437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1838481491
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
> [...]
> +      myPackage = wrapWithWarn "myPackage has been renamed to my-package" my-package;
> +    }
> +    ```
> +
> +    :::
> +  */
> +  wrapWithWarn =
> +    msg: pkg:

I think it's good to talk about these things as packages at the language level, because of the [package attrset definition](https://nix.dev/manual/nix/2.24/glossary#package-attribute-set), but until packages and derivations are untangled in more places I don't expect anyone to get it right anyway, if there even is such a thing as right (before more untangling, e.g. https://github.com/NixOS/nix/issues/6507, Nixpkgs code for rfc 92 dynamic derivations, etc).
(Also let's not make a fuss about it until that stuff is more relevant in Nixpkgs. I'm already oversharing.)
