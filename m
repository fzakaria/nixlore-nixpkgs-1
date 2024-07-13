From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastfm: init at 2.1.39
Date: Sat, 13 Jul 2024 02:16:10 +0000
Message-ID: <326415.rc1676687986@nixpkgs.nixlore.dev>
In-Reply-To: <326415.patch.45e75109dc77@nixpkgs.nixlore.dev>
References: <326415@nixpkgs.nixlore.dev> <326415.patch.45e75109dc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326415#discussion_r1676687986
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lastfm/package.nix b/pkgs/by-name/la/lastfm/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      curl
> +      xmlstarlet
> +      common-updater-scripts
> +    ];
> +    text = ''
> +      url=$(curl --silent "https://cdn.last.fm/client/Mac/updates.xml")
> +      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
> +      update-source-version lastfm "$version" --file=./pkgs/by-name/la/lastfm/package.nix

is `--file` really necessary?
