From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Wed, 20 Mar 2024 06:47:18 +0000
Message-ID: <292115.rc1531569369@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1531546300@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1531546300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1531569369
X-GitHub-Login: hcsch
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

I mentioned that above. The one with the headphone codec settings works, the log level one as well. The virtual item one I should maybe just drop, virtual items are cool but desktop Linux is not ready for them. The celluloid volume one I'm still fiddling with. I've tried a bunch of prop names, different rules sections and stared at pw-dump output, but no luck with that so far
