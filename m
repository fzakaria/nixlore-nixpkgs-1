From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 13:15:58 +0000
Message-ID: <296461.rc1562537756@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562284178@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562284178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562537756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    ninjaBuildPhase
> +    cp -r libmambapy ../libmambapy
> +    cd ../libmambapy
> +    pypaBuildPhase
> +  '';

We'd have to rewrite the ninja and pypa phases first: if we try to call either of them from pre/post hooks right now we'll cause infinite recursion
