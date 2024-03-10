From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lldap: bootstrap `jwt_secret` if not provided, lldap: remove emilylange from maintainers
Date: Sun, 10 Mar 2024 14:08:45 +0000
Message-ID: <294540.rc1518863518@nixpkgs.nixlore.dev>
In-Reply-To: <294540.patch.3a1e06218adc@nixpkgs.nixlore.dev>
References: <294540@nixpkgs.nixlore.dev> <294540.patch.3a1e06218adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294540#discussion_r1518863518
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -107,8 +107,21 @@ in
> [...]
> +      # lldap defaults to a hardcoded `jwt_secret` value if none is provided, which is bad, because
> +      # an attacker could create a valid admin jwt access token fairly trivially.
> +      # Because there are 3 different ways `jwt_secret` can be provided, we check if any one of them is present,
> +      # and if not, bootstrap a secret in `/var/lib/lldap/jwt_secret_file` and give that to lldap.
> +      script = lib.optionalString (!cfg.settings ? jwt_secret) ''
> +        if [[ -z "$LLDAP_JWT_SECRET_FILE" ]] && [[ -z "$LLDAP_JWT_SECRET" ]]; then
> +          if [[ ! -e "./jwt_secret_file" ]]; then
> +            ${lib.getExe pkgs.openssl} rand -base64 -out ./jwt_secret_file 32

Is this running with custom umask at the service level? If not I think it will create jwt_secret_file world readable... Perhaps do `(umask 027; openssl ...)`?
