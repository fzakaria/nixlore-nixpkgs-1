From: "iivusly" <iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lastfm: init at 2.1.39
Date: Sat, 13 Jul 2024 09:10:00 +0000
Message-ID: <326415.rc1676792888@nixpkgs.nixlore.dev>
In-Reply-To: <326415.rc1676687986@nixpkgs.nixlore.dev>
References: <326415@nixpkgs.nixlore.dev> <326415.rc1676687986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326415#discussion_r1676792888
X-GitHub-Login: iivusly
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

The `--file` part was from a template that someone else had me use on a previous pr that I wrote, I looked into the code of update-source-version and looks like its able to find the file from meta.position. Removed the --file part.
