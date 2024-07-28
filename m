From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/ca: add support for hashed certificates
Date: Sun, 28 Jul 2024 20:10:39 +0000
Message-ID: <303265.rc1694316552@nixpkgs.nixlore.dev>
In-Reply-To: <303265.patch.6fda2410533d@nixpkgs.nixlore.dev>
References: <303265@nixpkgs.nixlore.dev> <303265.patch.6fda2410533d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303265#discussion_r1694316552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -100,6 +112,18 @@ in
> [...]
> +  (mkIf cfg.useHashedCertificates {
> +    # Link all certificates in the hashed output to /etc/ssl/certs
> +    environment.etc = let
> +      hashed = "${pkgs.cacert.hashed}/etc/ssl/certs";
> +    in lib.mapAttrs' (name: _: {
> +      name = "ssl/certs/${name}";
> +      value = { source = "${hashed}/${name}"; };
> +    }) (builtins.readDir hashed);

Isn't this causing IFD? Could we just symlink the directory instead?
