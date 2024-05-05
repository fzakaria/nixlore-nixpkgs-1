From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: refactor linker data
Date: Sun, 05 May 2024 05:08:25 +0000
Message-ID: <305699.rc1590209652@nixpkgs.nixlore.dev>
In-Reply-To: <305699.patch.1f7b86005877@nixpkgs.nixlore.dev>
References: <305699@nixpkgs.nixlore.dev> <305699.patch.1f7b86005877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305699#discussion_r1590209652
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -7,7 +7,21 @@ buildGoModule rec {
> [...]
> +    hash = "sha256-MOFJnUjGocfHvO+8S/tcNEnXZBJdvk2oXU+gRNj3d1U=";
> +
> +    # Inspired by: https://github.com/NixOS/nixpkgs/blob/f2d7a289c5a5ece8521dd082b81ac7e4a57c2c5c/pkgs/applications/graphics/pdfcpu/default.nix#L20-L32
> +    # The trick used here is to write that information into files in `src`'s
> +    # `$out`, and then read them into the `ldflags`. We also delete the `.git`
> +    # directories in `src`'s $out afterwards, imitating what's done if
> +    # `leaveDotGit = false;`
> +    # %H -> commit hash; %cd -> committer date

This is mostly stylistic. Feel free to implement or not.

```suggestion
    # The intention here is to write the information into files in the `src`'s
    # `$out`, and use them later in other phases (in this case `preBuild`). 
    # In order to keep determinism, we also delete the `.git` directory
    # afterwards, imitating the default behavior of `leaveDotGit = false`.
    # More info about git log format can be found at `git-log(1)` manpage.
```
