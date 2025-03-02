From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: add simple listen.host setting, add example
Date: Sun, 02 Mar 2025 07:03:11 +0000
Message-ID: <386318.rc1976555801@nixpkgs.nixlore.dev>
In-Reply-To: <386318.rc1976552555@nixpkgs.nixlore.dev>
References: <386318@nixpkgs.nixlore.dev> <386318.rc1976552555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386318#discussion_r1976555801
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -278,6 +284,16 @@ in
> [...]
>        };
>  
> +      defaultListenHost = mkOption {
> +        type = types.nullOr types.nonEmptyStr;
> +        default = null;
> +        example = "0.0.0.0";
> +        description = ''
> +          Adds this to all listen.host blocks by default. Useful for using

Ah, such as ` 0.0.0.0` + `::`. You can specify multiple `listen` keys in the YAML, but Nix can’t have duplicate keys so you would need to duplicate the whole virtual host block with a new `listen` block to use Nix’s to-YAML config generator. This could be added for the user in the future to hide this from them (or do now?) where the option could take a list & concat the configs together. This leads to a more bloated YAML output but might be desired to usability from the module side.
