From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Thu, 21 Nov 2024 08:49:15 +0000
Message-ID: <356873.rc1851603554@nixpkgs.nixlore.dev>
In-Reply-To: <356873.rc1851035581@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.rc1851035581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1851603554
X-GitHub-Login: C0D3-M4513R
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

Also the current patchfile will completely remove the version, which will probably remove the version display on the top-left, right?
(this is still my own packaged slime-server, from my flake)
![image](https://github.com/user-attachments/assets/072c075f-470d-42a9-be4e-ae6fb8c91420)
