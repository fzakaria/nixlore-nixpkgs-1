From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud upgrade from 28 to 29 fails because of the Files app
Date: Thu, 09 Jan 2025 02:20:03 +0000
Message-ID: <322621.c2579045211@nixpkgs.nixlore.dev>
In-Reply-To: <322621@nixpkgs.nixlore.dev>
References: <322621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322621#issuecomment-2579045211
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Having the same issue trying to upgrade from 28 to 29. No unsafe path transitions though. In my attempts to fix this I backed up my nextcloud folder and tried a clean installation. To my surprise this also didn't work:
```
Jan 09 03:13:34 nixos nextcloud-setup-start[775403]: Cleaning up apps; these are now bundled in the webroot store-path!
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: Nextcloud is not installed - only a limited number of commands are available
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: Cannot write into "apps" directory.
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: This can usually be fixed by giving the web server write access to the apps directory or disabling the App Store in the config file.
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: An unhandled exception has been thrown:
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: Exception: Environment not properly prepared. in /nix/store/qwacbgnfpj9zv8vfvygcyj8w8q1fnlcw-nextcloud-29.0.10/lib/private/Console/Application.php:>
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: Stack trace:
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: #0 /nix/store/qwacbgnfpj9zv8vfvygcyj8w8q1fnlcw-nextcloud-29.0.10/console.php(101): OC\Console\Application->loadCommands(Object(Symfony\Component\Co>
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: #1 /nix/store/qwacbgnfpj9zv8vfvygcyj8w8q1fnlcw-nextcloud-29.0.10/occ(11): require_once('/nix/store/qwac...')
Jan 09 03:13:34 nixos nextcloud-setup-start[775406]: #2 {main}
Jan 09 03:13:34 nixos systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
Jan 09 03:13:34 nixos systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
Jan 09 03:13:34 nixos systemd[1]: Failed to start nextcloud-setup.service.
```
I'm a bit lost now. Any hints?
