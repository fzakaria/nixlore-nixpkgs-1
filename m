From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Thu, 12 Sep 2024 13:53:30 +0000
Message-ID: <332758.rc1756922415@nixpkgs.nixlore.dev>
In-Reply-To: <332758.rc1756911914@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev> <332758.rc1756911914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#discussion_r1756922415
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -911,6 +911,14 @@
> [...]
>    };
>  
> +  kulala-nvim = super.kulala-nvim.overrideAttrs {
> +    buildInputs = [ curl ];
> +    postPatch = ''
> +      substituteInPlace lua/kulala/config/init.lua \
> +        --replace 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
> +    '';

There is (https://github.com/NixOS/nixpkgs/pull/334913), but does it apply to `.setup` functions? From my extremely small lua knowledge, looks like yes

https://github.com/mistweaverco/kulala.nvim/blob/f6bbeeff6f8eaa2dc9b09148b6e0746ced5951ca/lua/kulala/config/init.lua#L93

Also, it is hard to find, so I would expect false bug reports like `kulala is not properly patched: curl is missing`
