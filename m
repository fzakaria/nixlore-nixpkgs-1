From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/soju: add option to overwrite generated configFile
Date: Sat, 18 Jan 2025 01:23:06 +0000
Message-ID: <340583.rc1920920395@nixpkgs.nixlore.dev>
In-Reply-To: <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
References: <340583@nixpkgs.nixlore.dev> <340583.patch.f00f508bdb5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340583#discussion_r1920920395
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
> @@ -122,6 +133,13 @@ in
> [...]
>        }
> +      {
> +        assertion = !(cfg.configFile != configFile && cfg.extraConfig != "");
> +        message = ''
> +          services.soju.configFile and services.soju.extraConfig
> +          must not be set at the same time.
> +        '';
> +      }

This assertion seems a bit weird to me -- why only check for `extraConfig` and none of the other options? Personally I think it would be better to remove the assertion and document that `extraConfig` only applies to the generated config file.
