From: "alexandrutocar" <alexandrutocar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Tue, 01 Apr 2025 16:52:43 +0000
Message-ID: <370473.c2769983978@nixpkgs.nixlore.dev>
In-Reply-To: <370473@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#issuecomment-2769983978
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A baikal
> /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1
> $ ls /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/
> share
> $ /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/share/php/baikal/vendor/bin/sabredav --help
> /nix/store/zmb53q47vqxjp9vik1qy9px7wpjaqi1q-baikal-0.10.1/share/php/baikal/vendor/sabre/dav/bin/sabredav: line 2: php: command not found
> ```
> 
> what's the intended way to use/run this? my intuition is that two things need to happen:
> 
>     1. wrap the binaries such that their dependencies (php, etc) are available on PATH (e.g. use `makeWrapper`/`wrapProgram`).
> 
>     2. symlink the binaries into `$out/bin`. if there's anything else important in `share/php/bakail/...` make sure it's made available in a standard output location too (e.g. if it builds manpages then install those to `$out/share/man`, etc).
> 
> 
> i don't know php idioms so if there's a different way this is supposed to be used just give me some steps to launch it and test basic 

To run Baikal, you need to execute its PHP code via PHP-FPM (PHP FastCGI Process Manager) along with a web server like Nginx. However, other configurations, such as using Apache, are also possible. There are instructions for different deployment methods in Baikal's documentation.

Now, setting up PHP-FPM and Nginx is not specific to Baikal but is necessary to run and test it as a web application (see [nextcloud](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/nixos/modules/services/web-apps/nextcloud.nix), [monica](https://github.com/NixOS/nixpkgs/blob/806f02ed2f348ffbc9b7a948979cf04fa8da1b8f/nixos/modules/services/web-apps/monica.nix) or [cloudlog](https://github.com/NixOS/nixpkgs/blob/77b584d61ff80b4cef9245829a6f1dfad5afdfa3/nixos/modules/services/web-apps/cloudlog.nix)). Their service definition files are long and crowded with options, scripts, and variables, but I doubt there is another way—other than manually following what the files specify.

By following Baikal’s instructions and reviewing its unofficial Dockerfiles, you can configure it to run—if you want to. I’m trying to wrap my head around the whole installation and configuration process, and if I succeed, I will open a PR to add `services.baikal`, and I could also test the package then.
