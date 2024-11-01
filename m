From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 14:18:31 +0000
Message-ID: <332699.rc1825874521@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825241144@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825241144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825874521
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +        in
> +        pkgs.runCommand "taler.conf" { } ''
> +          cat ${includes} > $out
> +          echo >> $out
> +          echo >> $out
> +          cat ${generatedConfig} >> $out
> +        '';
> +    };

This option defaults to the generated config file, but also allows the user to use an external one. Wouldn't this be useful?
