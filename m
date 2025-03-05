From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 12:16:27 +0000
Message-ID: <385393.rc1981292327@nixpkgs.nixlore.dev>
In-Reply-To: <385393.rc1981195661@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev> <385393.rc1981195661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#discussion_r1981292327
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/tytools/default.nix b/pkgs/development/embedded/tytools/default.nix
> @@ -5,34 +5,58 @@
> [...]
> +    runHook prebuild
> +
> +    ./bootstrap.sh
> +    ./felix -p Fast tyuploader
> +    ./felix -p Fast tycmd
> +    ./felix -p Fast tycommander
> +
> +    runHook postbuild

For future reference, running `rg 'runHook (pre|post)[a-z]'` finds:
- `pkgs/by-name/te/tetrio-plus/package.nix` uses lowercase `preinstall` and `postinstall`,
- `pkgs/by-name/ms/msecli/package.nix` uses lowercase `prebuild` and `postbuild`.

I'm not going to open PRs on this because I'm not familiar with either of those packages and I don't want responsibility for enforcing hook casing.
