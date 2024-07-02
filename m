From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Tue, 02 Jul 2024 22:00:50 +0000
Message-ID: <323196.rc1663214434@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1663214434
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,94 @@
> [...]
> +      wantedBy = ["multi-user.target"];
> +      wants = ["network-online.target"] ++ cfg.serviceDependencies;
> +      after = ["network-online.target"] ++ cfg.serviceDependencies;
> +
> +      preStart = ''
> +        if [ ! -f '${cfg.settings.passFile}' ]; then
> +          mkdir -p $(dirname ${cfg.settings.passFile})
> +          ${pkgs.openssl}/bin/openssl genpkey -out ${cfg.settings.passFile} -outform PEM -algorithm RSA -pkeyopt rsa_keygen_bits:4096

Just in case someone store their secrets in a directory with spaces in the name

```suggestion
          mkdir -p $(dirname '${cfg.settings.passFile}')
          ${pkgs.openssl}/bin/openssl genpkey -out '${cfg.settings.passFile}' -outform PEM -algorithm RSA -pkeyopt rsa_keygen_bits:4096
```
