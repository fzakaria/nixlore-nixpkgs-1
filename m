From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sun, 24 Nov 2024 07:49:40 +0000
Message-ID: <358335.rc1855387450@nixpkgs.nixlore.dev>
In-Reply-To: <358335.patch.67015516a998@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.patch.67015516a998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855387450
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/update.nix b/pkgs/by-name/al/alist/update.nix
> @@ -0,0 +1,50 @@
> [...]
> +    fi
> +
> +    # Using nix-update will cause webVersion to be overwritten.
> +    # The solution is to run update-source-version for web after nix-update to ensure that webVersion is correct.
> +    nix-update alist --version "$version"
> +
> +    # The --ignore-same-hash flag bypasses errors caused by the unchanged hash when the URL relies on a non-default version-key.
> +    update-source-version alist "$webVersion" --source-key=web --version-key=webVersion --ignore-same-hash

`--ignore-same-hash` is also needed.

Consider this situation: the latest `webVersion` is the same as `version`.  `nix-update` updates both versions to `3.40.0`.  Then `update-source-version` finds the "old" `webVersion` (`3.40.0`) equals to the latest one.  Without `--ignore-same-hash`, it will not update hash for `web`, which results in a wrong hash.
