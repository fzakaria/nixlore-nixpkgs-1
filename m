From: "ImUrX" <ImUrX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Wed, 20 Nov 2024 21:59:35 +0000
Message-ID: <356873.rc1851035581@nixpkgs.nixlore.dev>
In-Reply-To: <356873.r2449780255@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.r2449780255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851035581
X-GitHub-Login: ImUrX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/default.nix b/pkgs/by-name/sl/slimevr/default.nix
> @@ -0,0 +1,221 @@
> [...]
> +        cp --no-preserve=mode ${./Cargo.lock} Cargo.lock
> +
> +        # Manually apply program version in place of Git autodetection.
> +        sed '/git --no-pager tag /{n;N;N;d}' -i gui/vite.config.ts
> +        substituteInPlace gui/vite.config.ts \
> +          --replace-fail "const commitHash = execSync('git rev-parse --verify --short HEAD').toString().trim();" 'const commitHash = "";' \
> +          --replace-fail "const versionTag = execSync('git --no-pager tag --sort -taggerdate --points-at HEAD')" 'const versionTag = "v${version}";' \
> +          --replace-fail "const gitClean = execSync('git status --porcelain').toString() ? false : true;" 'const gitClean = true;'

wouldnt it make this easier to read in a patch file?
