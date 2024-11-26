From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Tue, 26 Nov 2024 07:14:59 +0000
Message-ID: <358647.rc1857932839@nixpkgs.nixlore.dev>
In-Reply-To: <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.patch.857a9b4abf6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1857932839
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +          fi
> +          if [ ! -f "${dls_pubkey}" ]; then
> +            ${pkgs.openssl}/bin/openssl rsa -in "${dls_privkey}" -outform PEM -pubout -out "${dls_pubkey}"
> +          fi
> +          if [ ! -f "${https_privkey}" ] || [ ! -f "${https_cert}" ]; then
> +            ${pkgs.openssl}/bin/openssl req -x509 -nodes \
> +              -days 3650 -newkey rsa:2048 -subj "/CN=fastapi-dls" \
> +              -keyout "${https_privkey}" -out "${https_cert}"

```suggestion
          if [ ! -f "${dls_privkey}" ]; then
            ${lib.getExe pkgs.openssl} genrsa -out "${dls_privkey}" 2048
          fi
          if [ ! -f "${dls_pubkey}" ]; then
            ${lib.getExe pkgs.openssl} rsa -in "${dls_privkey}" -outform PEM -pubout -out "${dls_pubkey}"
          fi
          if [ ! -f "${https_privkey}" ] || [ ! -f "${https_cert}" ]; then
            ${lib.getExe pkgs.openssl} req -x509 -nodes \
              -days 3650 -newkey rsa:2048 -subj "/CN=fastapi-dls" \
              -keyout "${https_privkey}" -out "${https_cert}"
```
