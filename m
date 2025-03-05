From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] granted: remove withFish flag completely
Date: Wed, 05 Mar 2025 16:56:25 +0000
Message-ID: <387013.rc1981813821@nixpkgs.nixlore.dev>
In-Reply-To: <387013.patch.bf5a2b16aefc@nixpkgs.nixlore.dev>
References: <387013@nixpkgs.nixlore.dev> <387013.patch.bf5a2b16aefc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387013#discussion_r1981813821
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/granted/package.nix b/pkgs/by-name/gr/granted/package.nix
> @@ -75,12 +72,11 @@ buildGoModule rec {
> [...]
> -    ''
> -    + lib.optionalString withFish ''
> +
>        # Install fish script
>        install -Dm755 $src/scripts/assume.fish $out/share/assume.fish
>        substituteInPlace $out/share/assume.fish \
> -        --replace /bin/fish ${fish}/bin/fish
> +        --replace-fail "#!/bin/fish" "#!/usr/bin/env fish"

```suggestion
        --replace-fail "#!/bin/fish" "#!${coreutils}/bin/env fish"
```

This is more explicit.
