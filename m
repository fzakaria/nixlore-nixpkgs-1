From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adminer-pematon: init at 4.12
Date: Sun, 24 Nov 2024 10:18:54 +0000
Message-ID: <358530.rc1855414879@nixpkgs.nixlore.dev>
In-Reply-To: <358530.patch.33f90436f536@nixpkgs.nixlore.dev>
References: <358530@nixpkgs.nixlore.dev> <358530.patch.33f90436f536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358530#discussion_r1855414879
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adminer-pematon/index.php b/pkgs/by-name/ad/adminer-pematon/index.php
> @@ -0,0 +1,35 @@
> +<?php
> +
> +namespace nixos {

Opinionated: I would modify this into something more functional, like:
```php
<?php

declare(strict_types=1);

namespace nixos {
    use AdminerPlugin;

    use function sprintf;

    function adminer_object(): object
    {
        require_once __DIR__ . '/plugins/plugin.php';

        if (!file_exists(__DIR__ . '/plugins.json')) {
            return new AdminerPlugin();
        }

        $plugins = array_map(
            static function (string $name): ?object {
                $plugin = sprintf('%s/plugins/%s.php', __DIR__, $name);

                if (!is_readable($plugin)) {
                    return null;
                }

                require $plugin;

                preg_match_all('/(\w+)/', $name, $matches);

                return new sprintf('Adminer%s', implode('', array_map('ucfirst', $matches[1])));
            },
            json_decode(file_get_contents(sprintf('%s/plugins.json', __DIR__), true))
        );

        return new AdminerPlugin(array_filter($plugins));
    }
}
```
