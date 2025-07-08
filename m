From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 08 Jul 2025 05:07:17 +0000
Message-ID: <398587.rc2191488040@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2191432993@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2191432993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2191488040
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/service.nix b/nixos/modules/services/networking/firewalld/service.nix
> @@ -0,0 +1,121 @@
> [...]
> +      firewalld service configuration files. See {manpage}`firewalld.service(5)`.
> +    '';
> +    default = { };
> +    type = attrsOf (submodule {
> +      options = {
> +        version = mkOption {
> +          type = nullOr nonEmptyStr;
> +          description = "";

These need to be kept because we need to transform them to be included in the xml file.
