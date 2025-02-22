From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 15:23:59 +0000
Message-ID: <383282.rc1966534045@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1966519227@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1966519227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966534045
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -201,14 +328,32 @@ in
> [...]
>  
>        serviceConfig = {
> -        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        ExecStart = ''${h2oExe} ${
> +          lib.escapeShellArgs (
> +            lib.optionals (cfg.mode != null) [
> +              "--mode"
> +              cfg.mode

Daemon feels old school to me. With systemd, services shouldn't need to daemonize themselves.

I see how you're using `test` mode throughout, that looks pretty good to me.

I think we should remove the `mode` option. It seems like a useless footgun. (We can add it back in the future if we're misunderstanding things.)
