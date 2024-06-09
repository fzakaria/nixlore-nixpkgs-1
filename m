From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: handle $sourceRoot that starts with dash
Date: Sun, 09 Jun 2024 23:18:35 +0000
Message-ID: <317106.rc1632417835@nixpkgs.nixlore.dev>
In-Reply-To: <317106.patch.192b17b56937@nixpkgs.nixlore.dev>
References: <317106@nixpkgs.nixlore.dev> <317106.patch.192b17b56937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317106#discussion_r1632417835
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -217,7 +217,12 @@ with pkgs;
>    } (writeScript "ensure-newer-sources-hook.sh" ''
>        postUnpackHooks+=(_ensureNewerSources)
>        _ensureNewerSources() {
> -        '${findutils}/bin/find' "$sourceRoot" \
> +        local r=$sourceRoot
> +        # Avoid passing option-looking directory to find. The example
> +        # is diffoscope-269:

```suggestion
        # Avoid passing option-looking directory to find. The example is diffoscope-269:
```
