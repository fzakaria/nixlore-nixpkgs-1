From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 15:59:09 +0000
Message-ID: <262594.rc1367928920@nixpkgs.nixlore.dev>
In-Reply-To: <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367928920
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -6,73 +6,119 @@
> [...]
> +    , variant
> +    , defaultFlags ? true
> +    , enableOddCrypto ? false
> +    , extraOptions ? [ ]
> +    , extraFlags ? [ ]
> +    , enableLto ? true
> +    , extraCFLAGS ? ""
> +    , extraLDFLAGS ? ""

Ok, let me put it a bit more firmly - this is not how to do things like this. The override mechanisms should be perfectly capable of producing the effects of all of this, without fugly flags like `defaultFlags`, `extraOptions`, `extraLDFlags` that users have to try and understand the behaviour of.

If this were the way to achieve things like this, we'd have thousands of `build*` functions kicking around `pkgs`.

For example, the effect of `extraLDFlags` can be achieved by something like:

```
wolfssl.overrideAttrs (prevAttrs: {
  env = prevAttrs.env // {
    NIX_LDFLAGS_COMPILE = prevAttrs.env.NIX_LDFLAGS_COMPILE or [] ++ ["-foo"];
  };
})
```

which also gives the overrider the ability to choose whether their flags come before or after the existing flags.. or replace the existing flags entirely (which also does away with the need for weird arguments like `defaultFlags`)
