From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Wed, 17 Jul 2024 18:51:21 +0000
Message-ID: <324462.rc1681578301@nixpkgs.nixlore.dev>
In-Reply-To: <324462.rc1680381801@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.rc1680381801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1681578301
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brainflow/package.nix b/pkgs/by-name/br/brainflow/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +    (cmakeBool "BUILD_BLE" buildBluetoothLowEnergy)
> +    (cmakeBool "BUILD_ONNX" buildONNX)
> +  ];
> +
> +  buildInputs =
> +    [ dbus ]
> +    ++ lib.optional (buildBluetooth || buildBluetoothLowEnergy) bluez
> +    ++ lib.optional useLibFTDI libftdi1;

I don't find that to be a particularly compelling reason, and would prefer to keep it this way. Is that okay with you?
