From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.network: add ipv6 parser
Date: Tue, 18 Jun 2024 19:50:08 +0000
Message-ID: <318712.rc1644968242@nixpkgs.nixlore.dev>
In-Reply-To: <318712.patch.52cc703bba09@nixpkgs.nixlore.dev>
References: <318712@nixpkgs.nixlore.dev> <318712.patch.52cc703bba09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318712#discussion_r1644968242
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -1014,6 +1014,19 @@ in {
>      then v
>      else k: v;
>  
> +  /** Convert a hexadecimal string to it's integer representation. For example:
> +
> +    fromHexString "FF" => 255
> +
> +    fromHexString (builtins.hashString "sha256" "test") => 9223372036854775807

We should add a function signature to the documentation. 
e.g.
~~~md
# Type

```
fromHexString :: String -> Int
```
~~~
