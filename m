From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtfm: 0.5.0 -> 0.6.0
Date: Sun, 02 Feb 2025 07:07:52 +0000
Message-ID: <378466.rc1938419804@nixpkgs.nixlore.dev>
In-Reply-To: <378466.rc1938341969@nixpkgs.nixlore.dev>
References: <378466@nixpkgs.nixlore.dev> <378466.rc1938341969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378466#discussion_r1938419804
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
> @@ -10,44 +10,59 @@
> [...]
> -  shardsFile = ./shards.nix;
> -  copyShardDeps = true;
> +  preBuild = ''
> +    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
> +    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/
> +
> +    mkdir -p gtk-doc
> +    for devdoc in "${gtk4'.devdoc}" "${pango'.devdoc}" "${libadwaita.devdoc}" "${webkitgtk_6_0.devdoc}" "${glib.devdoc}"; do

`lib.makeSearchPathOutput` does not work for this case, because `create_gtk_docset.cr` expects a directory, not a path. But  `symlinkJoin` fits good.
