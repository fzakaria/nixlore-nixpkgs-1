From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add build date
Date: Mon, 13 May 2024 13:56:48 +0000
Message-ID: <311345.rc1598523787@nixpkgs.nixlore.dev>
In-Reply-To: <311345.rc1598508299@nixpkgs.nixlore.dev>
References: <311345@nixpkgs.nixlore.dev> <311345.rc1598508299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311345#discussion_r1598523787
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symfony-cli/package.nix b/pkgs/by-name/sy/symfony-cli/package.nix
> @@ -27,6 +33,10 @@ buildGoModule rec {
>      "-X main.channel=stable"
>    ];
>  
> +  preBuild = ''
> +    ldflags+=" -X main.buildDate=$(cat SOURCE_DATE)"

Though are you sure about that, because there is also the line `git log -1 --pretty=%cd --date=format:'%Y-%m-%dT%H:%M:%SZ' > $out/SOURCE_DATE` so I guess it is in `$out` then?
