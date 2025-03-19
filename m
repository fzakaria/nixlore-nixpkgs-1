From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Wed, 19 Mar 2025 00:21:47 +0000
Message-ID: <369283.rc2002190844@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.6b1d9846e9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r2002190844
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/typst.section.md b/doc/languages-frameworks/typst.section.md
> @@ -0,0 +1,62 @@
> [...]
> +typst.withPackages.override (old: {
> +  typstPackages = old.typstPackages // {
> +    polylux = old.typstPackages.polylux.overrideAttrs (oldPolylux: {
> +      src = oldPolylux.src.overrideAttrs {
> +        outputHash = YourUpToDatePolyluxHash;
> +      };
> +    });
> +  };

```suggestion
  typstPackages = old.typstPackages.extend (final: previous: {
    polylux_0_4_0 = previous.polylux_0_4_0.overrideAttrs (oldPolylux: {
      src = oldPolylux.src.overrideAttrs {
        outputHash = YourUpToDatePolyluxHash;
      };
    });
  });
```
