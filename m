From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cebra: init at 0.5.0
Date: Tue, 22 Apr 2025 20:03:21 +0000
Message-ID: <400673.rc2054774303@nixpkgs.nixlore.dev>
In-Reply-To: <400673.patch.01478bf46872@nixpkgs.nixlore.dev>
References: <400673@nixpkgs.nixlore.dev> <400673.patch.01478bf46872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400673#discussion_r2054774303
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cebra/default.nix b/pkgs/development/python-modules/cebra/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "literate_dataclasses"
> +  ];
> +
> +  # Propagating dependencies leaks them through $PYTHONPATH which causes issues
> +  # when used in nix-shell.
> +  postFixup = ''
> +    rm $out/nix-support/propagated-build-inputs
> +  '';

They are supposed to be in PYTHONPATH. What do you mean by causing issues?
