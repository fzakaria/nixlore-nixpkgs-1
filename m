From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Fri, 24 Nov 2023 12:00:17 +0000
Message-ID: <267461.rc1404278667@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1404274793@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1404274793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1404278667
X-GitHub-Login: TomaSajt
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

I believe that because normal python scripts need to be wrapped (for the pythonpath), makeWrapper is included when building a python package
