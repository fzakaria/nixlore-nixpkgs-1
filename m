From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Thu, 29 May 2025 16:15:56 +0000
Message-ID: <410796.c2919904400@nixpkgs.nixlore.dev>
In-Reply-To: <410796@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#issuecomment-2919904400
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you refactor the stable and unstable version info to different files, like in the uiua example?
> 
> The updater script needs to override the filename. For example:
> 
> ```shell
> #!/usr/bin/env nix-shell
> #!nix-shell -i bash -p nix-update
> 
> nix-update --override-filename pkgs/by-name/ra/ranger/stable.nix ranger
> # add correct options
> ```
> 
> and
> 
> ```shell
> #!/usr/bin/env nix-shell
> #!nix-shell -i bash -p nix-update
> 
> nix-update --override-filename pkgs/by-name/ra/ranger/unstable.nix ranger-unstable
> # add nix-update options for Git commit updates
> ```
> 
> If you get this working, it'd be more idiomatic:
> 
> ```nix
> passthru.updaterScript = nix-update-script { extraArgs = [ "--override-filename" "asdf" "--whatever-unstable" "args" ]; }
> ```
> 
> Also add the unstable version as a new attrname to `all-packages.nix`: [3c1facf#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22](https://github.com/NixOS/nixpkgs/commit/3c1facf9a7a38bd5b3b1c2325a7da4bc47797a2d#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22)

May I know why `unstableGitUpdater` is not an acceptable solution?
