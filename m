From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Sat, 07 Jun 2025 12:14:36 +0000
Message-ID: <414522.rc2133790462@nixpkgs.nixlore.dev>
In-Reply-To: <414522.rc2132241965@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.rc2132241965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2133790462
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

`nix-shell maintainers/script/update.nix --argstr package inngest` IIRC (I'm not at my computer right now so the path may be wrong).

`update-source-version` doesn't update pnpmDeps hash unfortunately. You might need to use something more advanced like `nix-update`
