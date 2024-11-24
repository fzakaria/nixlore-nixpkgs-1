From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sun, 24 Nov 2024 07:44:16 +0000
Message-ID: <358335.rc1855386558@nixpkgs.nixlore.dev>
In-Reply-To: <358335.patch.67015516a998@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.patch.67015516a998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855386558
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/update.nix b/pkgs/by-name/al/alist/update.nix
> @@ -0,0 +1,50 @@
> [...]
> +        exit 0
> +    fi
> +
> +    # Using nix-update will cause webVersion to be overwritten.
> +    # The solution is to run update-source-version for web after nix-update to ensure that webVersion is correct.
> +    nix-update alist --version "$version"
> +
> +    # The --ignore-same-hash flag bypasses errors caused by the unchanged hash when the URL relies on a non-default version-key.

I do not think the reason is correct.

Before `nix-update`, `webVersion` is `3.39.2`.  After `nix-update`, `webVersion` is changed to `3.40.0`, which is wrong.  (Maybe open an issue to `nix-update`?)  Then, `update-source-version` changes `webVersion` to its latest version `3.39.2` **which is the same as the original one**, so its hash remains the same.
