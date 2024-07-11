From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 22:08:35 +0000
Message-ID: <326372.rc1674761142@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.7b9a81acb066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674761142
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    mktemp
> +    jre'
> +  ];
> +
> +  preCheck = ''
> +    export CHROMIUM_BIN_PATH=${lib.getExe chromium}
> +    export PDFTK_BIN_PATH=${lib.getExe pdftk}
> +    export QPDF_BIN_PATH=${lib.getExe qpdf}

This currently casues evaluation to [fail](https://gist.github.com/GrahamcOfBorg/a80c804b2a211250d938ae07e7b67f3d) due to `qpdf` not having a `meta.mainProgram` attribute. https://github.com/NixOS/nixpkgs/pull/326390 will fix this
