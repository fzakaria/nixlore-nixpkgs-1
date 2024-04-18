From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Thu, 18 Apr 2024 09:24:43 +0000
Message-ID: <279789.rc1570352010@nixpkgs.nixlore.dev>
In-Reply-To: <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.patch.eb6459a233c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1570352010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh b/pkgs/by-name/li/linuxhw-edid-fetcher/linuxhw-edid-fetch.sh
> @@ -0,0 +1,96 @@
> [...]
> +
> +    : "${repo:="$PWD"}"
> +
> +    if ! check_repo "$repo"; then
> +        repo="${TMPDIR:-/tmp}/edid"
> +        log "Not running inside 'https://github.com/linuxhw/EDID', downloading content to ${repo}"
> +        if ! check_repo "$repo"; then
> +            curl -L https://github.com/linuxhw/EDID/tarball/master | tar -zx -C "${repo}" --strip-components=1

```suggestion
            curl -L https://github.com/linuxhw/EDID/tarball/HEAD | tar -zx -C "${repo}" --strip-components=1
```
just in case they ever change the default branch
