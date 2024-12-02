From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 23:06:46 +0000
Message-ID: <361114.rc1866747489@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866747489
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +            case "$arg" in
> +              --relink-files) manuallyRelink=true ;;
> +              # Passthrough all other args
> +              *) args+=("$arg") ;;
> +            esac
> +        done
> +
> +        versionFile="${path}/.${name}.version"

```suggestion
        # shellcheck disable=SC2034
        versionFile="${path}/.${name}.version"
```
This triggers a shellcheck warning when `version` isn't set, causing the script's build to fail
