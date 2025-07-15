From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Passwords app crashes
Date: Tue, 15 Jul 2025 13:22:16 +0000
Message-ID: <425060.c3073586978@nixpkgs.nixlore.dev>
In-Reply-To: <425060@nixpkgs.nixlore.dev>
References: <425060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425060#issuecomment-3073586978
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here a reference flake where it also crashes: https://github.com/L-Zach/nixos-config_copy

Files inside `/var/lib/nextcloud/config`:
```
config
│   ├── config.php
│   └── override.config.php -> /nix/store/cnyixiiwr9jn09vz1zpgqs5g5s73lfni-nextcloud-config.php
```
Contents of `config.php/override.config.php` :
```
<?php

function nix_decode_json_file($file, $error) {
  if (!file_exists($file)) {
    throw new \RuntimeException(sprintf($error, $file));
  }
  $decoded = json_decode(file_get_contents($file), true);

  if (json_last_error() !== JSON_ERROR_NONE) {
    throw new \RuntimeException(sprintf("Cannot decode %s, because: %s", $file, json_last_error_msg()));
  }

  return $decoded;
}
$CONFIG = [
  'apps_paths' => [
    [ 'path' => '/nix/store/vl053jmgxirjl7b6br9zc6km77q04qk2-nextcloud-31.0.6-with-apps/apps', 'url' => '/apps', 'writable' => false ],
[ 'path' => '/nix/store/vl053jmgxirjl7b6br9zc6km77q04qk2-nextcloud-31.0.6-with-apps/nix-apps', 'url' => '/nix-apps', 'writable' => false ],
[ 'path' => '/nix/store/vl053jmgxirjl7b6br9zc6km77q04qk2-nextcloud-31.0.6-with-apps/store-apps', 'url' => '/store-apps', 'writable' => true ],

  ],
  'appstoreenabled' => false,
  'memcache.local' => '\OC\Memcache\APCu',
  'dbname' => 'nextcloud',
  'dbhost' => 'localhost',
  'dbuser' => 'nextcloud',
  
  
  'dbtype' => 'sqlite',
  
];

$CONFIG = array_replace_recursive($CONFIG, nix_decode_json_file(
  "/nix/store/j3k6vl919s4xpwp09n91q5l1mcj78196-nextcloud-settings.json",
  "impossible: this should never happen (decoding generated settings file %s failed)"
));
```
