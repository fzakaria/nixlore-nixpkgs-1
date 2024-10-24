From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:34:19 +0000
Message-ID: <350736.rc1814428593@nixpkgs.nixlore.dev>
In-Reply-To: <350736.patch.49606d943aa6@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.patch.49606d943aa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814428593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/combinators.nix b/pkgs/common-updater/combinators.nix
> @@ -120,21 +120,28 @@ rec {
> [...]
>        hasCommitSupport = lib.findSingle ({ supportedFeatures, ... }: supportedFeatures == [ "commit" ]) null null scripts != null;
> +      hasSilentSupport = lib.findFirst ({ supportedFeatures, ... }: supportedFeatures == [ "silent" ]) null scripts != null;
>        validateFeatures =
>          if hasCommitSupport then
>            ({ supportedFeatures, ... }: supportedFeatures == [ "commit" ] || supportedFeatures == [ "silent" ])
> +        else if hasSilentSupport then
> +          ({ supportedFeatures, ... }: supportedFeatures == [ "silent" ])
>          else

```suggestion
        else
          # No update script declares any supported feature to fail loudly on unknown features rather than silently discard them.
```
