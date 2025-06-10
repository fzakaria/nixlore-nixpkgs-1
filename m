From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.amqp-client: init at 2.3.0
Date: Tue, 10 Jun 2025 15:15:29 +0000
Message-ID: <415510.rc2138173763@nixpkgs.nixlore.dev>
In-Reply-To: <415510.patch.3da582722e74@nixpkgs.nixlore.dev>
References: <415510@nixpkgs.nixlore.dev> <415510.patch.3da582722e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415510#discussion_r2138173763
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/amqp-client/default.nix b/pkgs/development/ocaml-modules/amqp-client/default.nix
> @@ -0,0 +1,25 @@
> +{
> +  buildDunePackage,
> +  callPackage,
> +  amqp-client-base ? callPackage ./base.nix { },

This is weird. You should just inline the contents of `base.nix` into `default.nix` and inherit from `ampq-client` in the other two packages.
