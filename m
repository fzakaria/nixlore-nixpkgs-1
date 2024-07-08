From: "d4ilyrun" <d4ilyrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: added passthru.updateScript
Date: Mon, 08 Jul 2024 18:35:13 +0000
Message-ID: <325352.rc1669102178@nixpkgs.nixlore.dev>
In-Reply-To: <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
References: <325352@nixpkgs.nixlore.dev> <325352.patch.bea3a3f50c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325352#discussion_r1669102178
X-GitHub-Login: d4ilyrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
> @@ -0,0 +1,47 @@
> [...]
> +    exit 1
> +fi
> +
> +PACKAGE_NIX="$ROOT/package.nix"
> +LINUX_NIX="$ROOT/linux.nix"
> +DARWIN_NIX="$ROOT/darwin.nix"
> +
> +MIRU_LATEST_VER=$(curl -s "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/v//')

Please check whether the request returned a valid result (e.g. if the repository's name changes the version tag will be `null`, raising a rather unclear error message from `nix-prefetch-url`, which could be prevented)

```
--- SHOWING ERROR LOG FOR miru-5.1.6 ----------------------

error: unable to download 'https://github.com/ThaUnknown/mirud/releases/download/vnull/linux-Miru-null.AppImage': HTTP error 404

       response body:

       Not Found
error: hash '' has wrong length for hash type 'sha256'


--- SHOWING ERROR LOG FOR miru-5.1.6 ----------------------
The update script for miru-5.1.6 failed with exit code 1
```
