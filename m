From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 22:20:30 +0000
Message-ID: <332699.rc1825241144@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825241144
X-GitHub-Login: h7x4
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

I think it would be better if this was taken out of `options` and passed to `common.nix` via other means, since it doesn't look like something the module user should be touching directly. Since you're already adding it to `environment.etc`, maybe you could reference this value in `common.nix` instead?
