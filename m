From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Wed, 20 Mar 2024 06:09:59 +0000
Message-ID: <292115.rc1531546300@nixpkgs.nixlore.dev>
In-Reply-To: <292115.patch.72ed33777c6b@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.patch.72ed33777c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1531546300
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -24,6 +47,103 @@ in
> [...]
> +      extraConfig = lib.mkOption {
> +        # Two layer attrset is necessary before using JSON, because of the whole
> +        # config file not being a JSON object, but a concatenation of JSON objects
> +        # in sections.
> +        type = lib.types.attrsOf (lib.types.attrsOf json.type);
> +        default = { };
> +        example = lib.literalExpression ''{
> +          "log-level-debug" = {

Do these examples still work on 0.5? Not saying they don't, but I also haven't checked ^^"
