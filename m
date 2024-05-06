From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add `registries` option
Date: Mon, 06 May 2024 08:10:13 +0000
Message-ID: <292023.rc1590676903@nixpkgs.nixlore.dev>
In-Reply-To: <292023.patch.2dd814b2d0fc@nixpkgs.nixlore.dev>
References: <292023@nixpkgs.nixlore.dev> <292023.patch.2dd814b2d0fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292023#discussion_r1590676903
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -114,6 +115,26 @@ in
> [...]
> +      type = types.nullOr yaml.type;
> +      default = null;
> +      example = {
> +        mirrors."docker.io".endpoint = ["https://registry.example.com:5000"];
> +        configs."registry.example.com:5000" = {
> +          auth = {
> +            username = "";
> +            password = "";

Storing secrets in the nix store is bad practice in general. At least, we should be able to provide an alternative such as `passwordFile`, so users can drop a file somewhere and we should be able to use it.
