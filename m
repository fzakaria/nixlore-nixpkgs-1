From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Tue, 03 Feb 2026 01:55:25 +0000
Message-ID: <376299.rc2756786011@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2751745200@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2751745200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2756786011
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +              ${preInstall}
> +
> +              bun install \
> +                  --force \
> +                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
> +                  ${lib.escapeShellArgs installFlags} \
> +                  --frozen-lockfile

To be fair it does really seem clean use the of an arbritary dd command which I am uncomfortable with.

I want to request @winterqt to double check this, because I feel uncomfortable reviewing these's commands.
