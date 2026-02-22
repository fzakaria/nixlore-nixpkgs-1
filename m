From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Sun, 22 Feb 2026 21:01:58 +0000
Message-ID: <376299.rc2838503828@nixpkgs.nixlore.dev>
In-Reply-To: <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.patch.b9418dc9e318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2838503828
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +              ${preInstall}
> +
> +              bun install \
> +                  --force \
> +                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
> +                  ${lib.escapeShellArgs installFlags} \
> +                  ${lib.escapeShellArgs (lib.map (os: "--os=${os}") os)} \
> +                  ${lib.escapeShellArgs (lib.map (cpu: "--cpu=${cpu}") cpu)} \

Recommendation:

Use structuredAttrs rather than nix-based escaping.
