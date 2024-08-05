From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vkdevicechooser: init at 1.1
Date: Mon, 05 Aug 2024 00:49:32 +0000
Message-ID: <332235.rc1703433837@nixpkgs.nixlore.dev>
In-Reply-To: <332235.patch.94a555610950@nixpkgs.nixlore.dev>
References: <332235@nixpkgs.nixlore.dev> <332235.patch.94a555610950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332235#discussion_r1703433837
X-GitHub-Login: AndersonTorres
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

```suggestion
  mesonFlags = [ 
    (lib.mesonOption "c_args" "-I${lib.getInclude vulkan-validation-layers}/include")
  ];
```

P.S.: do not forget to run formatter.
