From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add option to overwrite generated configFile
Date: Sat, 18 Jan 2025 01:25:22 +0000
Message-ID: <340583.rc1920921032@nixpkgs.nixlore.dev>
In-Reply-To: <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
References: <340583@nixpkgs.nixlore.dev> <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340583#discussion_r1920921032
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -109,6 +109,17 @@ in
> [...]
> +
> +    configFile = mkOption {
> +      type = types.path;
> +      default = configFile;
> +      defaultText = "Config file generated from other options.";
> +      description = ''
> +        Path to config file. If this option is set, it will override any
> +        configuration done using other options.

, including `extraConfig`
