From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Thu, 25 Jul 2024 05:57:16 +0000
Message-ID: <329403.rc1690857137@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1690324569@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1690324569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690857137
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    more-itertools
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';
> +
> +  nativeCheckInputs = [

It seems you are right. I'm a bit confused, because I disabled some tests because of the executed pytest phase. When I now run it again, it actually does not run the tests..Who knows. 
I'll just add the `pytestCheckHook`
