From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 21 Nov 2023 22:44:11 +0000
Message-ID: <267461.rc1401301097@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1401284032@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1401284032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1401301097
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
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

This was the original script:
https://github.com/geophile/marcel/blob/master/bin/marcel
it's just a `bash` script which calls `python3`

This is why the `--prefix PYTHONPATH : "$program_PYTHONPATH"` hack needed to be used:  the default python wrapping logic would never wrap bash scripts
