From: "aftix" <aftix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nushellPlugins.hcl: init at 0.100.0
Date: Sat, 23 Nov 2024 23:22:48 +0000
Message-ID: <358184.rc1855293784@nixpkgs.nixlore.dev>
In-Reply-To: <358184.r2456505333@nixpkgs.nixlore.dev>
References: <358184@nixpkgs.nixlore.dev> <358184.r2456505333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358184#discussion_r1855293784
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/hcl.nix b/pkgs/shells/nushell/plugins/hcl.nix
> @@ -0,0 +1,42 @@
> [...]
> +  IOKit,
> +  CoreFoundation,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "nu_plugin_hcl";
> +  version = "0.100.0";

~This is the version of nushell, not of the plugin. The plugin had 0.88.1 tag released in Dec 2023, so that would be the base version, and the specific commit was released yesterday, so the correct version for this is
`0.88.1-unstable-2024-11-22` (<last version release>-unstable-<date of commit> for commits that are not version releases)~ Nevermind, I see that the Cargo.toml version was updated to 0.100.0 in that commit, so I think this version number is correct (AFAIK it can be based on metadata in the repo like that and not just git tags).
