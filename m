From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.32.7 -> 1.33.0
Date: Sun, 26 Jan 2025 11:40:19 +0000
Message-ID: <376765.rc1929726382@nixpkgs.nixlore.dev>
In-Reply-To: <376765.rc1929600213@nixpkgs.nixlore.dev>
References: <376765@nixpkgs.nixlore.dev> <376765.rc1929600213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376765#discussion_r1929726382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
> @@ -41,12 +41,20 @@ buildNpmPackage rec {
> [...]
> +    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +    npm_config_build_from_source = "true";
> +  };
> +
> +  npmRebuildFlags = [
> +    # FIXME one of the esbuild versions fails to download @esbuild/linux-x64
> +    "--ignore-scripts"
> +  ];

If I understand the lock file format correctly, then it should be in there, too but I could also be wrong
