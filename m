From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:42:23 +0000
Message-ID: <334482.rc1796707584@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795812868@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795812868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796707584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +      type = types.port;
> +      default = 3000;
> +      description = ''
> +        TCP port where pr-tracker socket listens.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {

nginx is the standard proxy we use in nginx. Lets make an option and everyone who wants to tinker with something else can do that but everyone who just wants to expose it, does not need to hand copy that very specific proxyPass. First time I set it up, it took me like 5 tries and I know what I am doing with nginx ;)

Why should we listen on a port which is likely already taken if we can listen on a socket? Sockets are usually way easier to handle and more compatible.
