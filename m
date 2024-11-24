From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: change user in maintenance scripts, use maintenance/run.php script
Date: Sun, 24 Nov 2024 23:29:48 +0000
Message-ID: <352521.rc1855577786@nixpkgs.nixlore.dev>
In-Reply-To: <352521.rc1855549884@nixpkgs.nixlore.dev>
References: <352521@nixpkgs.nixlore.dev> <352521.rc1855549884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352521#discussion_r1855577786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -48,10 +48,16 @@ let
> [...]
> -      makeWrapper ${php}/bin/php $out/bin/mediawiki-$(basename $i .php) \
> -        --set MEDIAWIKI_CONFIG ${mediawikiConfig} \
> -        --add-flags ${pkg}/share/mediawiki/maintenance/$i
> +    for i in changePassword createAndPromote deleteUserEmail resetUserEmail userOptions edit nukePage update; do
> +      echo "#! ${pkgs.runtimeShell}
> +      sudo=exec
> +      if [[ "\$USER" != ${user} ]]; then
> +        sudo='exec /run/wrappers/bin/sudo -u ${user}'

No idea what runuser is doing with the argument parsing but that is not going to work

```
/nix/store/wsspyqpbw0sc6pgr981zwf406j7bvqp5-util-linux-2.39.4-bin/bin/runuser -u "mediawiki" -- /nix/store/6l4k41xxsqyn9kkbqfppc2xiy3zb6xx5-php-with-extensions-8.1.30/bin/php /nix/store/qzlkidc9x5xn0njr794w27xc4aww73fs-mediawiki-full-1.41.4/share/mediawiki/maintenance/run.php --conf /nix/store/s2wii1dd4y7p0bgx8pf3g2xl40n28p07-LocalSettings.php /nix/store/qzlkidc9x5xn0njr794w27xc4aww73fs-mediawiki-full-1.41.4/share/mediawiki/maintenance/resetUserEmail.php
Error: user '/nix/store/s2wii1dd4y7p0bgx8pf3g2xl40n28p07-LocalSettings.php' does not exist
```
