From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inngest: init at 1.11.13
Date: Fri, 06 Jun 2025 14:32:34 +0000
Message-ID: <414522.rc2132313543@nixpkgs.nixlore.dev>
In-Reply-To: <414522.rc2132241965@nixpkgs.nixlore.dev>
References: <414522@nixpkgs.nixlore.dev> <414522.rc2132241965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414522#discussion_r2132313543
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

Here's how it would look like with Nushell, but you can do this with whichever language you want
```nu
#!/usr/bin/env nix-shell
#!nix-shell -i nu -p nushell common-updater-scripts

const pkg = 'pkgs/by-name/in/inngest/package.nix'

let tags = http get https://api.github.com/repos/inngest/inngest/tags
let newest = tags
  | sort-by name --natural --reverse
  | first
  | str trim --left --char 'v' name   # Trim off the `v` prefix
  | str substring 0..6 commit.sha     # Shorten commit SHA

update-source-version inngest $newest.name
open $pkg
  | str replace --regex 'shortCommit = ".*"' $'shortCommit = "($newest.commit.sha)"'
  | save $pkg
