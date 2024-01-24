From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deskreen: init at 2.0.4
Date: Wed, 24 Jan 2024 16:24:07 +0000
Message-ID: <282044.rc1465191067@nixpkgs.nixlore.dev>
In-Reply-To: <282044.rc1464254412@nixpkgs.nixlore.dev>
References: <282044@nixpkgs.nixlore.dev> <282044.rc1464254412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282044#discussion_r1465191067
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/Deskreen-${finalAttrs.version}.AppImage";
> +    hash = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
> +  };
> +
> +  deskreenUnwrapped = appimageTools.wrapType2 {
> +    name = "deskreen";
> +    src = finalAttrs.src;
> +    extraPkgs = pkgs: with pkgs; [

Why are you using this construction?

All the elements of this list are identical to the elements of the input set. 

However, when you use `with pkgs;` here, who is the one who takes precedence?
- either the (implicit) elements of `with pkgs;` - like `pkgs.alsa-lib` etc.?
- or the explicit elements of the input set?
