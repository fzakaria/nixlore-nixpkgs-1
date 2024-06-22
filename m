From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sat, 22 Jun 2024 18:13:50 +0000
Message-ID: <299309.rc1649758415@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1649738400@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1649738400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1649758415
X-GitHub-Login: nicomem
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

`host` and `port` do not have the same problem: if I try to set `settings.server.host = "foo"`, I get the assertion error.

I think this is because `host` and `port` are part of the `settings` option which allows setting even values that are not defined in the module (as the entire `settings` value is then formatted as the main YAML config file).
