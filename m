From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Fri, 24 Nov 2023 11:55:56 +0000
Message-ID: <267461.rc1404274793@nixpkgs.nixlore.dev>
In-Reply-To: <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1404274793
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marcel/package.nix b/pkgs/by-name/ma/marcel/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  doCheck = false; # cause the tests provided by marcel will read/write $HOME/.local/share/marcel and /tmp and use sudo
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/marcel \
> +        --replace python3 ${python3}/bin/python3
> +    wrapProgram $out/bin/marcel \

This is strange.
Usually wrapProgram is a script available from makeWrapper package, but you are using it without the package...
