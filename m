From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Wed, 22 Jan 2025 19:14:46 +0000
Message-ID: <265771.rc1925840394@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1925840394
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,182 @@
> [...]
> -    runHook postInstall
> +    # disable pre-build script and disable auto-updater
> +    yq -iPo=json '
> +      .bundle.resources = (.bundle.resources | map(select(. != "updater*")))
> +    ' src-tauri/tauri.conf.json
> +
> +    # copy shelter injection
> +    cp ${shelter} src-tauri/injection/shelter.js

Would be cool if we can symlink this instead; not sure if Dorion actually wants write permissions for it
