From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 22:56:19 +0000
Message-ID: <378705.rc1957205313@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957205313
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/default.nix b/nixos/tests/acme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  httpd = runTest (import ./webserver.nix {
> +    serverName = "httpd";
> +    group = "wwwrun";
> +    baseModule = {
> +      services.httpd = {
> +        enable = true;
> +        # This is the default by virtue of being the first defined vhost.
> +        virtualHosts.default = {

What does "first" mean here?  
It's not clear to me how that works, but I'm not too familiar with httpd or its module.
