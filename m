From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seafile: add persistent user, configurable storage path, and gc service
Date: Sun, 02 Jun 2024 22:30:51 +0000
Message-ID: <290104.rc1623663581@nixpkgs.nixlore.dev>
In-Reply-To: <290104.patch.faec50b54e15@nixpkgs.nixlore.dev>
References: <290104@nixpkgs.nixlore.dev> <290104.patch.faec50b54e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290104#discussion_r1623663581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -293,6 +340,54 @@ in
> [...]
> +            installedMinor=$(cat "${seafRoot}/server-setup" | cut -d"-" -f1 | cut -d"." -f2)
> +            pkgMajor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f1)
> +            pkgMinor=$(echo "${cfg.seafilePackage.version}" | cut -d"." -f2)
> +
> +            if [[ $installedMajor == $pkgMajor && $installedMinor == $pkgMinor ]]; then
> +               :
> +            else
> +                echo "Server not upgraded yet" >&2

```suggestion
            if [[ $installedMajor != $pkgMajor && $installedMinor != $pkgMinor ]]; then
                echo "Server not upgraded yet" >&2
```
