From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 01:31:47 +0000
Message-ID: <383282.rc1966378497@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965565533@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965565533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966378497
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +383,31 @@ in
> [...]
> +            let
> +              hasRoot = vhostSettings.acme.root != null;
> +            in
> +            acc
> +            // {
> +              "${vhostSettings.serverName}" = {
> +                group = mkDefault cfg.group;
> +                # if acme.root is null inherit config.security.acme Since

Comment copied from Nginx. Sure. I should fix it up.
