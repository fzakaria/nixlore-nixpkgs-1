From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 14:38:59 +0000
Message-ID: <288418.rc1487978029@nixpkgs.nixlore.dev>
In-Reply-To: <288418.rc1487733866@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev> <288418.rc1487733866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#discussion_r1487978029
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-harden.nix b/nixos/modules/security/systemd-harden.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +        execOnlyNix = lib.mkOption {
> +          type = types.bool;
> +          default = true;
> +          description = lib.mdDoc ''
> +            Mark whole system as non-executable with exception for `/nix/store`.
> +          '';
> +        };

I don't see how `mkEnableOption` would limit your docs in any way? The description is its one and only argument, it's just prefixed by "Whether to enable ..." which applies to all of them.
