From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 14:19:38 +0000
Message-ID: <414522.rc2132291101@nixpkgs.nixlore.dev>
In-Reply-To: <414522.rc2132241965@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.rc2132241965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132291101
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

So a top-level overview would be to get the list of available tags from the repo (e.g. by curl-ing `https://api.github.com/repos/inngest/inngest/tags`), get the newest one and there you'll have both the newest version and the corresponding commit SHA. There you need a way to edit the `package.nix` source file (we have a builtin tool for that called `update-source-version` under `common-updater-scripts`), and also replace the old hash with the new one.

You can do this in any language (Bash, Python, etc.) but I prefer using Nushell for this - I can show you an example in a moment. You only need to set the `passthru.updateScript` attribute to the script's path and your package will be updated automatically by CI
