From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Wed, 13 Nov 2024 00:17:27 +0000
Message-ID: <355271.rc1839056964@nixpkgs.nixlore.dev>
In-Reply-To: <355271.rc1837802286@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.rc1837802286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1839056964
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
>    optionalDrvAttr =
>      cond:
>      value: if cond then value else null;
> +
> +  /**
> +    Wrap a derivation such that instantiating it produces a warning.
> +

Changed it to wrap everything except those three attributes. Also added a sentence on what exactly it does, and a hint that it's related to `nix search`.
