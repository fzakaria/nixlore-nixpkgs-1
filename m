From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:57:31 +0000
Message-ID: <324911.rc1765635334@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1765623990@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1765623990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765635334
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -157,354 +285,594 @@ in
> [...]
> +        type = lib.types.path;
> +        default = "${cfg.package}/bin/oxenstored";
> +        defaultText = lib.options.literalExpression "\${config.virtualisation.xen.package}/bin/oxenstored";
> +        example = lib.options.literalExpression "\${config.virtualisation.xen.package}/bin/xenstored";
> +        description = ''
> +          Path to the Xen Store Daemon. This option is useful to
> +          switch between the legacy C-based Xen Store Daemon, and
> +          the newer OCaml-based Xen Store Daemon, `oxenstored`.

We can't, unfortunately. `oxenstored` does not support untrusted device domains, which is the main reason why Qubes OS (#341215) doesn't use it.
