From: "Builditluc" <Builditluc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 06:19:19 +0000
Message-ID: <332505.rc1708719090@nixpkgs.nixlore.dev>
In-Reply-To: <332505.rc1708685244@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.rc1708685244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708719090
X-GitHub-Login: Builditluc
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

After looking a bit, I've seen both being used. So ig we can just leave it there, since it works
