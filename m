From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 02 Feb 2026 00:28:33 +0000
Message-ID: <376299.rc2752168723@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2751745200@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2751745200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2752168723
X-GitHub-Login: kuflierl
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

@soyouzpanda see https://github.com/Eveeifyeve/nixpkgs/pull/2#issuecomment-3696592122
I have seen that opencode does some pretty interesting changes in their build script that might just be a hint to solving this.
