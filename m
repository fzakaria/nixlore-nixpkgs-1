From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Tue, 07 May 2024 18:08:22 +0000
Message-ID: <284161.rc1592880362@nixpkgs.nixlore.dev>
In-Reply-To: <284161.rc1580267167@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev> <284161.rc1580267167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#discussion_r1592880362
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
> @@ -22,6 +23,9 @@ stdenv.mkDerivation {
>      mkdir -p $out/etc/xdg/autostart
>      target=${name}.desktop
>      cp ${package}/share/applications/${srcPrefix}${name}.desktop $target
> +    ${lib.optionalString (extraArgs != []) ''
> +      sed -i '/Exec=.*/ s/$/ ${lib.escapeRegex (lib.escapeShellArgs extraArgs)}/' $target

Thank you for the suggestion, I was able to get it working based on this.
