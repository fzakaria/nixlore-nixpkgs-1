From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.tree-sitter-grammars: init at 0.22.5
Date: Tue, 25 Jun 2024 17:55:45 +0000
Message-ID: <320783.rc1653291630@nixpkgs.nixlore.dev>
In-Reply-To: <320783.rc1653196239@nixpkgs.nixlore.dev>
References: <320783@nixpkgs.nixlore.dev> <320783.rc1653196239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320783#discussion_r1653291630
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +        ''
> +      )
> +    ];
> +  };
> +
> +  preCheck = ''
> +    rm -r ${snakeCaseName}
> +  '';

This is "common" for python packages, it seems that `pytest` gets confused if a directory with the same name as the module is present during tests, (in this case `${snakeCaseName}` also corresponds to the module name provided by the *generated* grammar package).

It looks like it is fairly common for python packages (here an example: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/tree-sitter/default.nix#L45).
