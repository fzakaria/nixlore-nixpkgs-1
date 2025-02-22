From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 13:50:43 +0000
Message-ID: <383282.rc1966519227@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966519227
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

Is it useful (or even correct) to let the user select mode? The modes I see in `h2o --help`:

- `worker`: Is this an implementation detail of h2o? Does it make sense to start a worker without a master/daemon orchestrating it?
- `daemon`: I don't think this would play nicely with how the systemd unit is configured (Type=simple, IIRC). See [Example 6. Traditional forking services](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#id-1.10.5).
- `master`: This feels like the only mode that would play nicely with this systemd unit configuration.
- `test`: I can't see this being useful here.
