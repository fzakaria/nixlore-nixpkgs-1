From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stargazer: module bug fix and hardening
Date: Mon, 11 Mar 2024 19:28:02 +0000
Message-ID: <294795.rc1520316405@nixpkgs.nixlore.dev>
In-Reply-To: <294795.patch.be1336d8b84b@nixpkgs.nixlore.dev>
References: <294795@nixpkgs.nixlore.dev> <294795.patch.be1336d8b84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294795#discussion_r1520316405
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/stargazer.nix b/nixos/modules/services/web-servers/stargazer.nix
> @@ -83,6 +83,21 @@ in
> [...]
> +    allowCgiUser = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        When enabled, the stargazer procross will be given `CAP_SETGID`
> +        and `CAP_SETUID` so that is can run cgi processes as a different
> +        user. This is required if the `cgi-user` option is used for a route.
> +        Note that these capabilities could allow privilage escalation so be

privilage -> privilege
