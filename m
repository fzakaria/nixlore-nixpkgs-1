From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ynetd: add nixos module
Date: Wed, 19 Mar 2025 06:28:25 +0000
Message-ID: <391184.rc2002505732@nixpkgs.nixlore.dev>
In-Reply-To: <391184.patch.d625ccd0cdb1@nixpkgs.nixlore.dev>
References: <391184@nixpkgs.nixlore.dev> <391184.patch.d625ccd0cdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391184#discussion_r2002505732
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ynetd.nix b/nixos/modules/services/misc/ynetd.nix
> @@ -0,0 +1,103 @@
> [...]
> +  instanceOpts =
> +    { name, config, ... }:
> +    {
> +      options = {
> +        enable = mkEnableOption "ynetd instance ${name}";
> +
> +        bindAddress = mkOption {
> +          type = types.str;

Is `types.nonEmptyStr` more appropriate here & other places?
