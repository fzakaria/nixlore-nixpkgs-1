From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codecrafters-cli: init at 34
Date: Thu, 08 Aug 2024 01:01:34 +0000
Message-ID: <332505.rc1708282845@nixpkgs.nixlore.dev>
In-Reply-To: <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
References: <332505@nixpkgs.nixlore.dev> <332505.patch.57acdbdb666c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332505#discussion_r1708282845
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codecrafters-cli/package.nix b/pkgs/by-name/co/codecrafters-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "34";
> +  commit = "38dc748";
> +
> +  src = fetchFromGitHub {
> +    owner = "codecrafters-io";
> +    repo = "cli";
> +    rev = "v${version}";
> +    hash = "sha256-rNWGd+yUDIrL2P+1XEce+HH8KDfThrTPXW+EOrV/n3o=";

```suggestion
    hash = "sha256-rNWGd+yUDIrL2P+1XEce+HH8KDfThrTPXW+EOrV/n3o=";
    # A shortened git commit hash is part of the version output, and is
    # needed at build time. Use the `.git` directory to retrieve the 
    # commit SHA, and remove the directory afterwards since it is not needed
    # after that.
    leaveDotGit = true;
    postFetch = ''
      cd "$out"
      git rev-parse HEAD | cut --characters=1-7 | > "$out/COMMIT"
      find "$out" -name .git -print0 | xargs -0 rm -rf
    '';
```
