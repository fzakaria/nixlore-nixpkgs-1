From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildfly: init 24.0.1
Date: Tue, 11 Feb 2025 18:27:51 +0000
Message-ID: <380385.rc1951369225@nixpkgs.nixlore.dev>
In-Reply-To: <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev> <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385#discussion_r1951369225
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/wildfly/default.nix b/nixos/modules/services/web-servers/wildfly/default.nix
> @@ -0,0 +1,169 @@
> [...]
> +      userAdmin = mkOption {
> +        default = "admin";
> +        description = "Admin user who does the web management of Wildfly.";
> +        type = types.str;
> +      };
> +
> +      passwordAdmin = mkOption {
> +        default = "wildfly";

Secret values like passwords should be passed using a file
