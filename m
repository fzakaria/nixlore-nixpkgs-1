From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmdbctl: init at 1.4.6
Date: Tue, 29 Oct 2024 07:50:28 +0000
Message-ID: <352043.rc1820288083@nixpkgs.nixlore.dev>
In-Reply-To: <352043.rc1820286015@nixpkgs.nixlore.dev>
References: <352043@nixpkgs.nixlore.dev> <352043.rc1820286015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352043#discussion_r1820288083
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mmdbctl.nix b/nixos/tests/mmdbctl.nix
> @@ -0,0 +1,29 @@
> [...]
> +    { pkgs, ... }:
> +    {
> +      environment.systemPackages = [ pkgs.mmdbctl ];
> +    };
> +
> +  testScript = ''
> +    # DBIP-Country-Lite
> +    machine.succeed("mmdbctl verify ${pkgs.dbip-country-lite}/share/dbip/dbip-country-lite.mmdb | grep valid")

I shouldn't use nixosTests. I'm writing `passthru.tests` in the package now.
