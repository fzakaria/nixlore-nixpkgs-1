From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: change user in maintenance scripts, use maintenance/run.php script
Date: Sun, 24 Nov 2024 21:57:52 +0000
Message-ID: <352521.rc1855550047@nixpkgs.nixlore.dev>
In-Reply-To: <352521.patch.7c1f9a05ee59@nixpkgs.nixlore.dev>
References: <352521@nixpkgs.nixlore.dev> <352521.patch.7c1f9a05ee59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352521#discussion_r1855550047
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -48,10 +48,16 @@ let
> [...]
> -    for i in changePassword.php createAndPromote.php resetUserEmail.php userOptions.php edit.php nukePage.php update.php; do
> -      makeWrapper ${php}/bin/php $out/bin/mediawiki-$(basename $i .php) \
> -        --set MEDIAWIKI_CONFIG ${mediawikiConfig} \
> -        --add-flags ${pkg}/share/mediawiki/maintenance/$i
> +    for i in changePassword createAndPromote deleteUserEmail resetUserEmail userOptions edit nukePage update; do
> +      echo "#! ${pkgs.runtimeShell}
> +      sudo=exec
> +      if [[ "\$USER" != ${user} ]]; then

```suggestion
      if [[ "\$(id -u)" != ${user} ]]; then
```
