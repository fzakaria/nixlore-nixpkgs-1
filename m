From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Tue, 23 Sep 2025 00:07:54 +0000
Message-ID: <421686.rc2370676152@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2370676152
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/update.sh b/pkgs/by-name/ty/typst-full/update.sh
> @@ -0,0 +1,29 @@
> [...]
> +currentDate=$(date -u +%F)
> +latestVersion="0-unstable-${currentDate}"
> +
> +if [[ "$currentVersion" != "$latestVersion" ]]; then
> +    currentVersionEscaped=$(echo "$currentVersion" | sed -re 's|[.+]|\\&|g')
> +    latestVersionEscaped=$(echo "$latestVersion" | sed -re 's|[.+]|\\&|g')
> +
> +    sed -i.cmp "$packageNix" -re "/\bversion\b\s*=/ s|\"$currentVersionEscaped\"|\"$latestVersionEscaped\"|"

No need to create backup, there's nothing unstable about this. 

```suggestion
    sed -i -E "s|(version = \")[^\"]*(\";)|\1${latestVersion}\2|" pkgs/by-name/ty/typst-full/package.nix
```
