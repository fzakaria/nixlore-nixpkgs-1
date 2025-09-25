From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Thu, 25 Sep 2025 14:57:41 +0000
Message-ID: <388939.rc2379461770@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373147383@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373147383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2379461770
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
> @@ -0,0 +1,537 @@
> [...]
> +              description = "The default bind address the web server should listen on unless overriden by the BIND_ADDRESS environment variable";
> +            };
> +          };
> +
> +          worker = {
> +            default_health_server_port = mkOption {
> +              type = types.port;
> +              default = 10130;

I changed it to 33130 (looks to offer a good free range for multi-workers), tell me if you know a better port :)
