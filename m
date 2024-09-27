From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefly III: fails while upgrading the system in firefly-iii-maintenance.sh
Date: Fri, 27 Sep 2024 06:22:32 +0000
Message-ID: <344821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344821
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've notices the update on my server failing and firefly III seems to be the reason..
I've looked up the problem with journalctl and got that log:
```console
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12016]:   10  app/Exceptions/Handler.php:234
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12016]:       FireflyIII\Jobs\MailError::__construct(["unknown@example.com"], "", "127.0.0.1")
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:    UnexpectedValueException
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:   There is no existing directory at "/nix/store/l559364qmlqhd1yc7r6b8lfr6nzyvskv-firefly-iii-6.1.19/storage/logs" and it could not be crea>
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:   at vendor/monolog/monolog/src/Monolog/Handler/StreamHandler.php:205
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     201▕             });
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     202▕             $status = mkdir($dir, 0777, true);
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     203▕             restore_error_handler();
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     204▕             if (false === $status && !is_dir($dir) && strpos((string) $this->errorMessage, 'File exists') === false) {
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:   ➜ 205▕                 throw new \UnexpectedValueException(sprintf('There is no existing directory at "%s" and it could not be created: >
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     206▕             }
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     207▕         }
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     208▕         $this->dirCreated = true;
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:     209▕     }
Sep 27 08:10:36 mydomain rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh[12031]:       +8 vendor frames 

```

I opended up the firefly-iii-maintenance.sh and noticed the paths used in that sh-file seem to refer to an older nix store path of firefly which is not present.

I am unable to rebuild my system and found no way too work around that issue. 


### Notify maintainers
@savyajha @PatrickDaG 


### Metadata
```console
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux
copying path '/nix/store/91d27rjqlhkzx7mhzxrir1jcr40nyc7p-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.52, NixOS, 24.11 (Vicuna), 24.11.20240923.30439d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/p2hby44a0qzrnd1vxcpcgfav6160rmcv-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344821
