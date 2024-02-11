From: "dudeofawesome" <dudeofawesome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Sun, 11 Feb 2024 06:00:17 +0000
Message-ID: <287582.rc1485481952@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1485481952
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,117 @@
> [...]
> +      default = "http://localhost:8080";
> +      description = mdDoc ''
> +        The api server endpoint
> +      '';
> +    };
> +
> +    log-file = mkOption {
> +      type = types.nullOr types.path;

I'm not sure if `types.path` is the correct type to use here. Would `string` be preferable?
