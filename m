From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Refactor setup process
Date: Sat, 16 Nov 2024 18:15:51 +0000
Message-ID: <355087.rc1845171596@nixpkgs.nixlore.dev>
In-Reply-To: <355087.patch.84af416af626@nixpkgs.nixlore.dev>
References: <355087@nixpkgs.nixlore.dev> <355087.patch.84af416af626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355087#discussion_r1845171596
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -142,43 +120,59 @@ let
> [...]
> +
> +    # In order to avoid race conditions creating the CA for selfsigned certs,
> +    # we have a separate service which will create the necessary files.
> +    (lib.mkIf cfg.preliminarySelfsigned {
> +      path = [ pkgs.minica ];
> +      # Working directory will be /tmp
> +      script = ''
> +        test -e ca/key.pem || minica \

Also inline minica path:
```nix
      # Working directory will be /tmp
      script = ''
        test -e ca/key.pem || ${lib.getExe pkgs.minica} \
``` 

(Can't put a native suggestion for some reason)
