From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 15:19:57 +0000
Message-ID: <357830.rc1854086797@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1853755935@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1853755935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854086797
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Group = cfg.group;
> +        ExecStart = ''
> +          ${lib.getExe cfg.package} listen \
> +            --config /etc/omnom/config.yml \
> +            ${lib.optionalString cfg.debug "-d"}
> +        '';
> +        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/omnom") "omnom";
> +        StateDirectoryMode = lib.mkIf (cfg.dataDir == "/var/lib/omnom") "0750";

You're absolutely right, this isn't necessary.
