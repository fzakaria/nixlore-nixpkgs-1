From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sat, 23 Nov 2024 16:13:27 +0000
Message-ID: <358335.rc1855219200@nixpkgs.nixlore.dev>
In-Reply-To: <358335.patch.67015516a998@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.patch.67015516a998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855219200
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/update.nix b/pkgs/by-name/al/alist/update.nix
> @@ -0,0 +1,50 @@
> [...]
> +    if [[ "$oldVersion" == "$version" ]]; then
> +        echo "Already up to date!"
> +        exit 0
> +    fi
> +
> +    nix-update alist --version "$version"
> +
> +    update-source-version alist "$webVersion" --source-key=web --version-key=webVersion

```suggestion
    update-source-version alist "$webVersion" --source-key=web --version-key=webVersion --ignore-same-hash
```

This fixes the following error:

```console
Going to be running update for following packages:
 - alist-3.39.2

Press Enter key to continue...

Running update for:
 - alist-3.39.2: UPDATING ...
 - alist-3.39.2: ERROR

--- SHOWING ERROR LOG FOR alist-3.39.2 ----------------------

update-source-version: error: Both the old and new source hashes of 'alist.web' were equivalent. Please fix the package's source URL to be dependent on '${version}'!


--- SHOWING ERROR LOG FOR alist-3.39.2 ----------------------
The update script for alist-3.39.2 failed with exit code 1
```

Please adding a comment about why `--ignore-same-hash` is necessary.
