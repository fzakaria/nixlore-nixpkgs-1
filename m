From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Fri, 12 Jul 2024 23:40:09 +0000
Message-ID: <325540.rc1676560445@nixpkgs.nixlore.dev>
In-Reply-To: <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.patch.2da41055fea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1676560445
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -28,38 +29,48 @@
> [...]
>    # For ARM here: https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html
>    # If you set "march" to "native", specify "mtune" as well; otherwise, it will be set to "generic". (credit to: https://lemire.me/blog/2018/07/25/it-is-more-complicated-than-i-thought-mtune-march-in-gcc/)
> -  # For example, if you have an AMD Ryzen CPU, you will set "march" to "x86-64" and "mtune" to "znver2"
>    march ? "",
> +  # Apple Silicon Chips (M1, M2, M3 and so on DO NOT use mtune)
> +  # For example, if you have an AMD Ryzen CPU, you will set "mtune" to "znver2"
>    mtune ? "",
> +  mcpu ? "",

I'm still not convinced it's worth introducing the callPackage arguments. Conceptually, it'd be more consistent to require users to use something like:

```nix
let
  withMarch = march: oldAttrs: {
    env = oldAttrs.env // { NIX_CFLAGS_COMPILE = env.NIX_CFLAGS_COMPILE or "" + "-march=${march}"; };
  };
  pkgs' = mapAttrs (_: withMarch "x86_64-v3") pkgs;
in {
  inherit (pkgs') koboldcpp llama-cpp ollama;
}
```

It's a bit of a mouthful, but it's consistent and (fairly) universal. To contrast, while you could `koboldcpp.override { march = "..."; }`, you couldn't `blender.override { march = "..."; }` because it's an ad hoc argument.

I guess it wouldn't hurt much to let this through, I'll look at this again in the morning. I'll try not to delay merging any further than that
