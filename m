From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 14 Mar 2024 14:56:24 +0000
Message-ID: <287236.rc1525028602@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1525014728@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1525014728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1525028602
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,504 @@
> [...]
> +                    WgPort = config.port;
> +                  }
> +                '';
> +                description = ''
> +                  Additional configuration that exists before the first start and
> +                  later overrides the existing values in `config.json`.
> +
> +                  WARNING: this is not an upstream feature, see below for details.

I would see an upstream feature built on top of [`ConfigInput` structure ](https://github.com/netbirdio/netbird/pull/1586/files#diff-a669c9314247b993250fdcde6c802c8f689df6e5ce935ad890a4548c7b380a9aR39) currently used for modifying configs by CLI flags.

It would use a different format and possibly have higher priority due to being executed later in the startup process.

This NixOS option would still be useful for configurations not supported by `ConfigInput`.
