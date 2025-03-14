From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Fri, 14 Mar 2025 19:36:29 +0000
Message-ID: <380731.rc1996171267@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc1996125816@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc1996125816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r1996171267
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,89 @@
> [...]
> +        File path containing environment variables for configuring the beszel-agent service in the format of an EnvironmentFile. See {manpage}`systemd.exec(5)`.
> +      '';
> +    };
> +    extraPath = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      default = [ ];
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).

I think we could check for nvidia/amd GPU packages being enabled and pre-emptively  add them to the path.
