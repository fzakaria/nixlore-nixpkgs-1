From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 02 Mar 2025 17:39:05 +0000
Message-ID: <379534.rc1976678822@nixpkgs.nixlore.dev>
In-Reply-To: <379534.patch.113bc4823a4f@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev> <379534.patch.113bc4823a4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#discussion_r1976678822
X-GitHub-Login: hadilq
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

Not sure but shouldn't `check == null` give use the same behavior as `check == false`?
