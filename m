From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefly-iii-setup fails with incorrect cipher or incorrect key length
Date: Fri, 19 Jul 2024 10:16:55 +0000
Message-ID: <328395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328395
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When installing firefly-iii on an empty system, the systemd service `firefly-iii-setup` fails, giving this error message:
```
 Unsupported cipher or incorrect key length. Supported ciphers are: aes-128-cbc, aes-256-cbc, aes-128-gcm, aes-256-gcm.
 at vendor/laravel/framework/src/Illuminate/Encryption/Encrypter.php:62
    58▕
    59▕         if (! static::supported($key, $cipher)) {
    60▕             $ciphers = implode(', ', array_keys(self::$supportedCiphers));
    61▕
 ➜  62▕             throw new RuntimeException("Unsupported cipher or incorrect key length. Supported ciphers are: {$ciphers}.");
    63▕         }
    64▕
    65▕         $this->key = $key;
    66▕         $this->cipher = $cipher;
     +24 vendor frames
 25  app/Exceptions/Handler.php:208
     Illuminate\Auth\AuthManager::__call("check", [])
     +3 vendor frames
 29  artisan:35
     Illuminate\Foundation\Console\Kernel::handle(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. On a blank machine, configure
```
  services.firefly-iii = {
    enable = true;
    settings.APP_KEY_FILE = "/appkeyfile";
  };

  system.activationScripts.setup_keyfile = ''
    echo "mysecretpassword" > /appkeyfile
    chown firefly-iii:firefly-iii /appkeyfile
  '';
```
2. Boot the machine, the service `firefly-iii-setup` should appear failed

(Note that I encountered the bug originally when the `APP_KEY_FILE` already existed on the system before enabling firefly-iii, so I consider it out of cause of the bug)

I created a very simple debug bench for it, feel free to use it in order to reproduce the bug, or debug it.
Just run `nix run` on the branch `debug_firefly` of the repo https://github.com/litchipi/nixos-service-builder

### Expected behavior

Should succeed, and setup firefly-iii out of the box

### Notify maintainers

@savyajha 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.162, NixOS, 24.05 (Uakari), 24.05.20240714.53e81e7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/hkv63lvykwr520xf8yv2gcw3s78fjfpd-source`
```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328395
