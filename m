From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: enable for darwin
Date: Mon, 28 Apr 2025 02:23:35 +0000
Message-ID: <400246.rc2062808455@nixpkgs.nixlore.dev>
In-Reply-To: <400246.patch.eecf05db12e7@nixpkgs.nixlore.dev>
References: <400246@nixpkgs.nixlore.dev> <400246.patch.eecf05db12e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400246#discussion_r2062808455
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -60,27 +60,28 @@ writeScript "update-${pname}" ''
>  
>    # this is a list of sha256 and tarballs for both arches
>    # Upstream files contains python repr strings like b'somehash', hence the sed dance
> -  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep '\.tar\.[a-z0-9]\+'`
> +  shasums=`cat $HOME/shasums | sed -E s/"b'([a-f0-9]{64})'?(.*)"/'\1\2'/ | grep '\.\(tar\.[a-z0-9]\+\|dmg\)$' | grep -v mac-EME-free`

not entirely happy about this `grep -v` filter. Maybe worth looking for a better positive filter that would only match for exact `mac/` matches.
