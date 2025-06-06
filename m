From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 13:51:29 +0000
Message-ID: <414522.rc2132241965@nixpkgs.nixlore.dev>
In-Reply-To: <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.patch.39b837e08596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132241965
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/inngest
> +  '';
> +
> +  ldflags = [
> +    "-s -w"
> +    "-X github.com/inngest/inngest/pkg/inngest/version.Version=${version}"
> +    "-X github.com/inngest/inngest/pkg/inngest/version.Hash=${shortCommit}"

This should either be omitted or updated by an update script, otherwise someone would have to manually regenerate the commit SHA every time when updating this package
