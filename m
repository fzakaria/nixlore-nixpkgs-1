From: "sigmike" <sigmike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Mon, 05 Aug 2024 07:32:43 +0000
Message-ID: <332235.rc1703667461@nixpkgs.nixlore.dev>
In-Reply-To: <332235.rc1703433837@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.rc1703433837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703667461
X-GitHub-Login: sigmike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkdevicechooser/package.nix b/pkgs/by-name/vk/vkdevicechooser/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # Help vulkan-loader find the validation layers
> +  setupHook = writeText "setup-hook" ''
> +    addToSearchPath XDG_DATA_DIRS @out@/share
> +  '';
> +
> +  mesonFlags = [ "-Dc_args=-I${vulkan-validation-layers}/include" ];

Thanks for the suggestion. But this line is actually not necessary anymore (6756372f68c54c085b7f274ddbc106e89d874963).
