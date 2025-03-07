From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Fri, 07 Mar 2025 00:09:11 +0000
Message-ID: <387173.rc1984213390@nixpkgs.nixlore.dev>
In-Reply-To: <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev> <387173.patch.97e14a10acaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1984213390
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -872,13 +874,6 @@ rec {
> [...]
>    '';
> 
> -  # This provides /bin/sh, pointing to bashInteractive.
> -  # The use of bashInteractive here is intentional to support cases like `docker run -it <image_name>`, so keep these use cases in mind if making any changes to how this works.
> -  binSh = runCommand "bin-sh" { } ''
> -    mkdir -p $out/bin
> -    ln -s ${bashInteractive}/bin/bash $out/bin/sh
> -  '';

So...turns out GitLab Runner hardcodes the expected shell locations.

https://gitlab.com/gitlab-org/gitlab-runner/-/blob/e4f0655edd7a5fd57dac31408a0fc6152be06374/shells/bash.go#L20-37

Need to consider something like `extraContents` to let users add additional files into the image.

This might be what's causing https://github.com/NixOS/nixpkgs/pull/387173#discussion_r1982638800, not the lack of `exec` support.
