From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 20 Nov 2024 21:57:18 +0000
Message-ID: <356873.rc1851033333@nixpkgs.nixlore.dev>
In-Reply-To: <356873.r2449780255@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.r2449780255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851033333
X-GitHub-Login: ImUrX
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

you can override part of config when running the tauri cli via the ``--config``, but I guess there is no way of doing that with the cargo tauri hook
