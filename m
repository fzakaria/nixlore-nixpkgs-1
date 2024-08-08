From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 06:11:49 +0000
Message-ID: <332505.rc1708708243@nixpkgs.nixlore.dev>
In-Reply-To: <332505.rc1708685244@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.rc1708685244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708708243
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    # needed at build time. Use the `.git` directory to retrieve the
> +    # commit SHA, and remove the directory afterwards since it is not needed
> +    # after that.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      cd "$out"
> +      git rev-parse HEAD | cut --characters=1-7 > $out/COMMIT
> +      find "$out" -name .git -print0 | xargs -0 rm -rf

It's what's been done in previous packages (see https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1271327627). I don't have strong feelings about keeping this code or replacing it with `rm -rf`.
