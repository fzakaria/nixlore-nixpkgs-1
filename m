From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 02 Mar 2025 22:35:21 +0000
Message-ID: <379534.rc1976734923@nixpkgs.nixlore.dev>
In-Reply-To: <379534.rc1976678822@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev> <379534.rc1976678822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#discussion_r1976734923
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -1,410 +1,707 @@
> [...]
>  
> +  # Returns true if we should link the specified plugins.
> +  shouldLink =
> +    check: packages:
> +    assert builtins.isList packages;
> +    if check == true then
> +      true
> +    else if check == false then

I'll probably just remove `null` as an option. Thought about it a bit, it complicates docs too.
