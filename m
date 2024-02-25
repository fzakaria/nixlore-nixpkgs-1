From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 12:00:56 +0000
Message-ID: <278374.rc1501805753@nixpkgs.nixlore.dev>
In-Reply-To: <278374.patch.53bb990cd02e@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.patch.53bb990cd02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501805753
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
> @@ -0,0 +1,252 @@
> [...]
> +
> +  # The linking for this normally ignores missing symbols, which is inconvenient for figuring out why subpages may be
> +  # failing to load their library modules. Force it to report them at linktime instead of runtime.
> +  env.NIX_LDFLAGS = "--unresolved-symbols=report-all";
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  enableParallelChecking = false;

Why disable parallel checking? It is better to add a comment to explain this
