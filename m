From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Sun, 13 Oct 2024 13:44:30 +0000
Message-ID: <348238.rc1798347271@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#discussion_r1798347271
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/platform-constraints.nix b/lib/platform-constraints.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # Because this uses lib.meta.platformMatch internally it supports the same set
> +  # of platform constraints.
> +  evalConstraints =
> +    platform: initialValue:
> +    let
> +      operations = {
> +        OR = lib.any lib.id;
> +        AND = lib.all lib.id;

(I am not a native, so feel free to ignore this comment)

Wouldn't this naming be better?

```suggestion
        ANY = lib.any lib.id;
        ALL = lib.all lib.id;
```
