From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 22 Feb 2025 16:15:51 +0000
Message-ID: <378705.rc1966547735@nixpkgs.nixlore.dev>
In-Reply-To: <378705.rc1957205313@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.rc1957205313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1966547735
X-GitHub-Login: m1cr0man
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

Yeah sadly there's no default marker for a vhost like in nginx, it is fully dependent on the order of the declaration. This comment is just highlighting that the vhost will be selected as the default/fallback as it is the first one defined. Yes, I'm assuming that Nix attrset ordering is preserved. Whether that is true or not doesn't _really_ matter, the test will simply fail if it ever changes ;)
