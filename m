From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.5.1 -> 2025.6.0
Date: Fri, 27 Jun 2025 17:48:40 +0000
Message-ID: <420516.rc2172553091@nixpkgs.nixlore.dev>
In-Reply-To: <420516.rc2172274385@nixpkgs.nixlore.dev>
References: <420516@nixpkgs.nixlore.dev> <420516.rc2172274385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420516#discussion_r2172553091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -34,21 +34,26 @@ let
> [...]
>  
>    patches = [
>      ./electron-builder-package-lock.patch
>      ./dont-auto-setup-biometrics.patch
> -    ./set-exe-path.patch # ensures `app.getPath("exe")` returns our wrapper, not ${electron}/bin/electron
> -    ./skip-afterpack-and-aftersign.patch # on linux: don't flip fuses, don't create wrapper script, on darwin: don't try copying safari extensions, don't try re-signing app
> -    ./dont-use-platform-triple.patch # since out arch doesn't match upstream, we'll generate and use desktop_napi.node instead of desktop_napi.${platform}-${arch}.node
> +    ./fix-lock-files.diff

```suggestion
    # The nixpkgs tooling trips over upstreams inconsistent lock files, so we fixed them by running npm install open@10.2.1 and cargo b
    ./fix-lock-files.diff
```
