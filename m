From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: change user in maintenance scripts, use maintenance/run.php script
Date: Sun, 24 Nov 2024 21:57:03 +0000
Message-ID: <352521.rc1855549884@nixpkgs.nixlore.dev>
In-Reply-To: <352521.patch.7c1f9a05ee59@nixpkgs.nixlore.dev>
References: <352521@nixpkgs.nixlore.dev> <352521.patch.7c1f9a05ee59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352521#discussion_r1855549884
X-GitHub-Login: Mic92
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

A bit more portable, in case someone disables sudo for whatever reasons...

```suggestion
        become=(exec "${util-linux}/bin/runuser" -u "${user}" --)
```

It might be not as convenient but than it's just a `sudo` away.
