From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefly III: fails while upgrading the system in firefly-iii-maintenance.sh
Date: Fri, 27 Sep 2024 06:51:23 +0000
Message-ID: <344821.c2378526784@nixpkgs.nixlore.dev>
In-Reply-To: <344821@nixpkgs.nixlore.dev>
References: <344821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344821#issuecomment-2378526784
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@savyajha
Oh that was a quick answer, thank you :)
removing the config.php in the cache directory fixed my issue. Firefly is running again :)
the file is gone now (rld865prwn8v8r1yiz7xpkvgz5d70sgl-firefly-iii-maintenance.sh) but I looked it up at it's new directory (/nix/store/bmp10c984wa3d9bnayiz6hfj9266p9xy-firefly-iii-maintenance.sh):
```
#!/nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash
set -a
APP_ENV=local
APP_URL=...
DB_CONNECTION=sqlite
DB_HOST=localhost
.... private mail config ....
APP_KEY="$(< /nix/store/x1x61bfvsjg9lzbclzid9fhybw5gybqx-keyfile)"

set +a


touch /var/lib/firefly-iii/storage/database/database.sqlite
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan cache:clear
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan package:discover
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan firefly-iii:upgrade-database
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan firefly-iii:laravel-passport-keys
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan view:cache
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan route:cache
/nix/store/86r39ckr1y52v7zs2ikcf6l2knr7xasy-firefly-iii-6.1.19/artisan config:cache
```
seems like the path of the maintainance.sh differs to the nix store paths in the bash-script as well. But I didn't fully understood that nix store-path things ever.
Looks good for me now. Should we close the issue or try to find out why that happened?
