From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: quote string config values
Date: Fri, 10 May 2024 16:54:41 +0000
Message-ID: <310616.rc1596993331@nixpkgs.nixlore.dev>
In-Reply-To: <310616.patch.8bbf84c1a4b6@nixpkgs.nixlore.dev>
References: <310616@nixpkgs.nixlore.dev> <310616.patch.8bbf84c1a4b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310616#discussion_r1596993331
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
> @@ -10,7 +10,15 @@ import ../make-test-python.nix ({ pkgs, lib, php, ... }: {
> [...]
>        virtualHosts."phpfpm" =
>          let
> -          testdir = pkgs.writeTextDir "web/index.php" "<?php phpinfo();";
> +          testdir = pkgs.writeTextDir "web/index.php" ''
> +            <?php
> +              phpinfo();
> +              $envNames = array('keyword', 'characters', 'quoted');
> +              foreach ($envNames as &$env) {

```suggestion
              foreach ($envNames as $env) {
```
