From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: init at 0.9.5
Date: Fri, 01 Mar 2024 14:01:40 +0000
Message-ID: <277481.rc1509054198@nixpkgs.nixlore.dev>
In-Reply-To: <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev> <277481.patch.df993bb5b618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481#discussion_r1509054198
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  unpackCmd = ''
> +    echo "File to unpack: $curSrc"
> +    if ! [[ "$curSrc" =~ \.dmg$ ]]; then return 1; fi
> +    mnt=$(mktemp -d -t ci-XXXXXXXXXX)
> +
> +    function finish {
> +      echo "Detaching $mnt"
> +      /usr/bin/hdiutil detach $mnt -force

Hum, I  do not like that impurity...
