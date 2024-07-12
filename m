From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-autoshare: init at 1.0.0b6
Date: Fri, 12 Jul 2024 07:48:00 +0000
Message-ID: <310093.rc1675457844@nixpkgs.nixlore.dev>
In-Reply-To: <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
References: <310093@nixpkgs.nixlore.dev> <310093.patch.2ac5ea7729f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310093#discussion_r1675457844
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-autoshare/package.nix b/pkgs/by-name/gi/git-autoshare/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  build-system = with python3Packages; [setuptools-scm];
> +  dependencies = with python3Packages; [appdirs click pyyaml];
> +
> +  # Tests require network
> +  doCheck = false;
> +
> +  makeWrapperArgs = [
> +    "--set-default GIT_AUTOSHARE_GIT_BIN ${git}/bin/git"

```suggestion
    "--set-default GIT_AUTOSHARE_GIT_BIN ${lib.getExe git}"
```
