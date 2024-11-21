From: "gale-explores" <gale-explores@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Thu, 21 Nov 2024 01:18:47 +0000
Message-ID: <356873.rc1851186192@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851033333@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851033333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851186192
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +          --replace-fail "const commitHash = execSync('git rev-parse --verify --short HEAD').toString().trim();" 'const commitHash = "";' \
> +          --replace-fail "const versionTag = execSync('git --no-pager tag --sort -taggerdate --points-at HEAD')" 'const versionTag = "v${version}";' \
> +          --replace-fail "const gitClean = execSync('git status --porcelain').toString() ? false : true;" 'const gitClean = true;'
> +
> +        # This fixes Tauri ignoring `--target`, and looking in the wrong place for the
> +        # `slimevr` binary when bundling. I'm not sure why this works.
> +        tmp=$(mktemp)
> +        ${jq}/bin/jq '.bundle.active = false' gui/src-tauri/tauri.conf.json > "$tmp"

`tauriBuildFlags` exist, though didn't work here. Luckily, I figured out the root issue, so none of this is relevant anymore.
