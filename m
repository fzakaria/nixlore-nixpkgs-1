From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] treewide: drop useless pytest-runner
Date: Sun, 15 Sep 2024 14:37:50 +0000
Message-ID: <328922.rc1760060785@nixpkgs.nixlore.dev>
In-Reply-To: <328922.patch.0d683ad8790d@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev> <328922.patch.0d683ad8790d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922#discussion_r1760060785
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -39,6 +39,9 @@ let self = python3.pkgs.buildPythonApplication rec {
>      # don't try to use gtar on darwin/bsd
>      substituteInPlace testing/functional/test_restart.py \
>        --replace-fail 'tarcmd = "gtar"' 'tarcmd = "tar"'
> +
> +    substituteInPlace pyproject.toml \
> +      --replace-fail '"pytest-runner",' ""

```suggestion
```
It may no longer be necessary due to the update.
