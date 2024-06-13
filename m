From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add updateScript
Date: Thu, 13 Jun 2024 20:02:35 +0000
Message-ID: <317185.rc1638809522@nixpkgs.nixlore.dev>
In-Reply-To: <317185.patch.9c5852513f21@nixpkgs.nixlore.dev>
References: <317185@nixpkgs.nixlore.dev> <317185.patch.9c5852513f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317185#discussion_r1638809522
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/update.sh b/pkgs/by-name/pl/platformsh/update.sh
> @@ -0,0 +1,16 @@
> [...]
> +old_version=$(nix-instantiate --eval -A platformsh.version | jq -e -r)
> +
> +if [[ $version == "$old_version" ]]; then
> +    echo "New version same as old version, nothing to do." >&2
> +    exit 0
> +fi
> +
> +update-source-version platformsh "$version"

This can be tested by invalidating the old hashes, changing the version and running

```
nix-shell maintainers/scripts/update.nix --argstr package platformsh
```

(or I guess the script directly)

It looks like only the `x86_64-linux` hash is being updated, and it doesn't look like update-source-version can easily be adapted for others (there's `--system`, but it fails if you call it multiple times)

My recommendation is to make this script generate a JSON file containing something like
```json
{
  "version": "5.0.13",
  "hashes": {
     "linux_arm64": "...",
     "linux_amd64": "...",
     "darwin_all": "..."
  }
}
```

And then change the Nix code to read the version and hashes from the file instead. This way there's no need to rewrite Nix source code.

You can get the hashes using

```
linux_amd64_hash=$(nix-prefetch-url https://github.com/platformsh/cli/releases/download/5.0.14/platform_$version_linux_amd64.tar.gz)
```
