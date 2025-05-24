From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] catnap: init at 0-unstable-2024-11-19, nixos/tests: catnap
Date: Sat, 24 May 2025 17:28:28 +0000
Message-ID: <410591.rc2105890187@nixpkgs.nixlore.dev>
In-Reply-To: <410591.patch.f869a118acfd@nixpkgs.nixlore.dev>
References: <410591@nixpkgs.nixlore.dev> <410591.patch.f869a118acfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410591#discussion_r2105890187
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catnap/fallback-config.patch b/pkgs/by-name/ca/catnap/fallback-config.patch
> @@ -0,0 +1,59 @@
> [...]
> ++++ b/scripts/test_config.toml
> +@@ -11,8 +11,8 @@ kernel    = {icon = ">", name = "kernel", color = "(MA)"}
> + desktop   = {icon = ">", name = "desktp", color = "(CN)"}
> + terminal  = {icon = ">", name = "term", color = "(RD)"}
> + shell     = {icon = ">", name = "shell", color = "(MA)"}
> +-packages  = {icon = ">", name = "packages", color = "(GN)"}
> +-weather   = {icon = ">", name = "weather", color = "(BE)"}
> ++# packages  = {icon = ">", name = "packages", color = "(GN)"}

`packages` command is broken fully on nixos, `nix-env` and `wc` are missing.

command should be something like https://gitlab.com/jschx/ufetch/-/merge_requests/76/diffs

this should be fixed upstream but catnap can be used without `packages` in nixos, or with `packages` enabled outside nixos via nix.
