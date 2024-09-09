From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbao: init at 2.0.0
Date: Mon, 09 Sep 2024 18:20:41 +0000
Message-ID: <334485.rc1750728242@nixpkgs.nixlore.dev>
In-Reply-To: <334485.patch.dd8885c36fb1@nixpkgs.nixlore.dev>
References: <334485@nixpkgs.nixlore.dev> <334485.patch.dd8885c36fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334485#discussion_r1750728242
X-GitHub-Login: cipherboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +          ]
> +        }
> +    '';
> +
> +  # TODO: Enable the NixOS tests after adding OpenBao as a NixOS service in an upcoming PR and
> +  # adding NixOS tests
> +  #
> +  # passthru.tests = { inherit (nixosTests) vault vault-postgresql vault-dev vault-agent; };

One other note, it looks like `vault-postgres` tests with Postgres [as a storage backend](https://github.com/NixOS/nixpkgs/blob/4b9592ba68ab782014bb2f169ab3c48cd87a0f5a/nixos/tests/vault-postgresql.nix#L35-L43) (based on the created tables), which this release does not support. OpenBao 2.1.0 [will support Postgres](https://github.com/openbao/openbao/pull/467), barring unforseen issues.
