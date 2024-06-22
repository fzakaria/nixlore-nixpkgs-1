From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sat, 22 Jun 2024 16:13:38 +0000
Message-ID: <299309.rc1649738400@nixpkgs.nixlore.dev>
In-Reply-To: <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1649738400
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -379,6 +380,15 @@ in
>                Do not include raw secrets in nix settings.
>              '';
>            }
> +          # Removed options. Cannot use mkRemovedOptionModule (or similar methods) due to errors.
> +          # See https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2038240493
> +          {
> +            assertion = !((instance.settings.server ? host) || (instance.settings.server ? port));

Haven't tested this, but wouldn't the `host` and `port` options have the same issue of never getting to this assertion ....
