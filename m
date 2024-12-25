From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: change user in maintenance scripts, use maintenance/run.php script
Date: Wed, 25 Dec 2024 18:25:22 +0000
Message-ID: <352521.rc1897444826@nixpkgs.nixlore.dev>
In-Reply-To: <352521.rc1894634279@nixpkgs.nixlore.dev>
References: <352521@nixpkgs.nixlore.dev> <352521.rc1894634279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352521#discussion_r1897444826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -48,10 +48,16 @@ let
> [...]
> +      become=(exec)
> +      if [[ \"\$(id -u)\" != ${user} ]]; then
> +        become=(exec /run/wrappers/bin/sudo -u ${user} --)
> +      fi
> +      \"\''${become[@]}\" ${php}/bin/php ${pkg}/share/mediawiki/maintenance/run.php --conf ${mediawikiConfig} \
> +        ${pkg}/share/mediawiki/maintenance/$i.php \"\$@\"
> +      " > $out/bin/mediawiki-$i
> +      chmod +x $out/bin/mediawiki-$i

Thanks!

> `sed` to remove leading indentation in the resulting output script. and EOF indentation should be left like this, same level as for.

Or we just use cat and remove 2 indentation. I don't think it is important to have the two spaces there.
