From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passbolt: init at 4.9.1
Date: Thu, 14 Nov 2024 08:42:59 +0000
Message-ID: <288856.c2475736564@nixpkgs.nixlore.dev>
In-Reply-To: <288856@nixpkgs.nixlore.dev>
References: <288856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288856#issuecomment-2475736564
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently (will push at some point, after patching the logs and cache directories to writeable paths), the main error seems to be about a missing plugin `EmailQueue` (trace from `strace -f` when running `cake` :
```
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/authentication/src/Plugin.php", {st_mode=S_IFREG|0444, st_size=998, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/authentication/src/Plugin.php", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=998, ...}, AT_EMPTY_PATH) = 0
read(4, "<?php\ndeclare(strict_types=1);\n\n"..., 998) = 998
close(4)                                = 0
access("/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/Plugin.php", F_OK) = -1 ENOENT (No such file or directory)
access("/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/EmailQueuePlugin.php", F_OK) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/App.php", {st_mode=S_IFREG|0444, st_size=8178, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Core/App.php", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=8178, ...}, AT_EMPTY_PATH) = 0
read(4, "<?php\ndeclare(strict_types=1);\n\n"..., 8178) = 8178
close(4)                                = 0
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/plugins/EmailQueue", 0x7ffe56553f90, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/Exception/MissingPluginException.php", {st_mode=S_IFREG|0444, st_size=736, ...}, AT_SYMLINK_NOFOLLOW) = 0
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/Exception", {st_mode=S_IFDIR|0555, st_size=4096, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Core/Exception/MissingPluginException.php", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=736, ...}, AT_EMPTY_PATH) = 0
read(4, "<?php\ndeclare(strict_types=1);\n\n"..., 736) = 736
close(4)                                = 0
newfstatat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../cakephp/cakephp/src/Core/Exception/CakeException.php", {st_mode=S_IFREG|0444, st_size=3634, ...}, AT_SYMLINK_NOFOLLOW) = 0
openat(AT_FDCWD, "/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/cakephp/cakephp/src/Core/Exception/CakeException.php", O_RDONLY) = 4
newfstatat(4, "", {st_mode=S_IFREG|0444, st_size=3634, ...}, AT_EMPTY_PATH) = 0
read(4, "<?php\ndeclare(strict_types=1);\n\n"..., 3634) = 3634
close(4)                                = 0
```
The file :
`/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/EmailQueuePlugin.php` does not exist but `/nix/store/jwir61h9zrpascrp6wqxznzcrsdyyz1f-passbolt_api-4.9.1/vendor/composer/../lorenzo/cakephp-email-queue/src/EmailQueue.php` does.

I have no idea how to fix this, I've checked a few of the paths defined in config/paths.php and they look alright.
