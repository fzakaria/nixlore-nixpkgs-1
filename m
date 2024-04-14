From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce types.hexStr
Date: Sun, 14 Apr 2024 10:25:11 +0000
Message-ID: <301039.rc1564613505@nixpkgs.nixlore.dev>
In-Reply-To: <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
References: <301039@nixpkgs.nixlore.dev> <301039.patch.a8eb148ac044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301039#discussion_r1564613505
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -373,6 +373,14 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    hexStr = mkOptionType {
> +      name = "hexStr";
> +      description = "hexadecimal value represented as string";

I think the hexadecimal is still just a representation of something, presumably bytes.
```suggestion
      description = "bytes represented as a string of hexadecimals";
```

That reminds me, shouldn't we check that it's an even number of hex digits?
Half bytes would be rare. The only case I can think of is short 12-bit hex color codes of three hex digits, but that should just be a distinct type (and probably a type that also allows 24-bit color codes, and a `#`).

```suggestion
      description = "string of hexadecimal bytes";
```

Maybe that's a bit vague. For a more syntax oriented description:

```suggestion
      description = "string of hexadecimal pairs";
```

Or if I'm wrong about half bytes:

```suggestion
      description = "string of hexadecimal digits";
```
```suggestion
      description = "string of hexadecimals";
```
