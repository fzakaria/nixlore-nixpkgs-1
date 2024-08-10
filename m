From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sx: add desktop file and providedSessions
Date: Sat, 10 Aug 2024 19:05:58 +0000
Message-ID: <333678.rc1712690505@nixpkgs.nixlore.dev>
In-Reply-To: <333678.rc1712684686@nixpkgs.nixlore.dev>
References: <333678@nixpkgs.nixlore.dev> <333678.rc1712684686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333678#discussion_r1712690505
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
> @@ -27,14 +30,33 @@ stdenvNoCC.mkDerivation rec {
>  
>    postInstall = ''
>      patsh -f $out/bin/sx -s ${builtins.storeDir}
> +
> +    install -Dm755 -t $out/share/xsessions ${

I would suggest a let-in for better readability, but it's nothing serious.
