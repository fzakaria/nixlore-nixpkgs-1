From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomi: embed version information
Date: Sat, 10 May 2025 23:15:14 +0000
Message-ID: <403076.rc2083317318@nixpkgs.nixlore.dev>
In-Reply-To: <403076.patch.b305042e477e@nixpkgs.nixlore.dev>
References: <403076@nixpkgs.nixlore.dev> <403076.patch.b305042e477e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403076#discussion_r2083317318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
> @@ -19,6 +19,15 @@ buildGoModule rec {
> [...]
>  
> +  # https://github.com/babarot/gomi/blob/v1.6.0/.goreleaser.yaml#L20-L22
> +  ldflags = [
> +    "-X main.version=v${version}"
> +    # cd path/to/gomi; git switch -d "v${version}"; git show --format='%h' HEAD --quiet
> +    "-X main.revision=da44e9f"
> +    # cd path/to/gomi; git switch -d "v${version}"; date --date="@$(git show --format='%ct' HEAD --quiet)" --utc +'%Y-%m-%dT%H:%M:%SZ'
> +    "-X main.buildDate=2025-03-17T05:38:26Z"

These strike me as update burdens that are prone to go out of sync with drive-by bumps. consider using `leaveDotGit` in the source and extract the info into files in `postFetch` followed by deleting `.git` to ensure the hash is stable. There are examples to grep for in nixpkgs. Remember each time you modify the src expression you must also update the hash
