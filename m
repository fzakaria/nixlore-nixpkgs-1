From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add option to overwrite generated configFile
Date: Sun, 10 Nov 2024 10:06:28 +0000
Message-ID: <340583.rc1835646474@nixpkgs.nixlore.dev>
In-Reply-To: <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
References: <340583@nixpkgs.nixlore.dev> <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340583#discussion_r1835646474
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -109,6 +109,17 @@ in
> [...]
> +      type = types.path;
> +      default = configFile;
> +      defaultText = "Config file generated from other options.";
> +      description = ''
> +        Path to config file. If this option is set, it will override any
> +        configuration done using other options.
> +      '';
> +      example = literalExpression "./soju.conf";

Relative paths are specifically not allowed.
