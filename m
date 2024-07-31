From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebeat: Improve options
Date: Wed, 31 Jul 2024 08:23:08 +0000
Message-ID: <322425.rc1698104281@nixpkgs.nixlore.dev>
In-Reply-To: <322425.rc1696917164@nixpkgs.nixlore.dev>
References: <322425@nixpkgs.nixlore.dev> <322425.rc1696917164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322425#discussion_r1698104281
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -41,23 +47,28 @@ in
> [...]
> -          options = {
> -            type = mkOption {
> -              type = types.str;
> -              default = name;
> -              description = ''
> -                The input type.
> +        default = { };
> +        type = types.attrsOf (

Looks like it is working. I tested a couple configurations and just had one issue with an assertion. Also this is nothing I changed in this commit, it was just changed due to new formatting standard which has been introduced in https://github.com/NixOS/nixpkgs/pull/326407.
