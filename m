From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:24:28 +0000
Message-ID: <405607.rc2098395223@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098364893@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098364893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098395223
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -381,6 +381,7 @@ in
>            APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
>            APP_LOG_DIR = "${cfg.dataDir}/var/log";
>          };
> +        phpPackage = lib.mkDefault cfg.package.passthru.php;

> Looks better right?

Agreed, deferring to the package makes sense.

> Likely phpPackage should be overriden in the davis package.

`phpPackage` is a nixos option on [services.phpfpm.pools.\<name>.phpPackage](https://search.nixos.org/options?channel=24.11&show=services.phpfpm.pools.%3Cname%3E.phpPackage&from=0&size=50&sort=relevance&type=packages&query=phpPackage+phpfpm), so the davis package cannot affect it.

I don't know how much you know about PHP apps, but phpfpm is a small daemon responsible for executing the php scripts. The davis package itself doesn't have any binaries/executables, it's just a collection of php files and assets.

phpfpm creates a systemd service which is responsible for executing the php, basically boiling down to `php /nix/store/path/to/davis/index.php`

Due to upstream issues, it is crucial that (for now) davis is used with php83 and not php84. Hence the only real place to affect which version of php is used to execute davis is with this phpfpm `phpPackage` option.

Does that clarify the situation?
