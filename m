From: "highjeans" <highjeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Sat, 07 Jun 2025 11:33:28 +0000
Message-ID: <414522.rc2133766754@nixpkgs.nixlore.dev>
In-Reply-To: <414522.rc2132241965@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.rc2132241965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2133766754
X-GitHub-Login: highjeans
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

Quick question, how do I manually run the update script (i want to check if it works and if the hash for `pnpmDeps` gets updated too)? I remember seeing it somewhere, is it something like `nix-build -A inngest.passThru.updateScript`?
