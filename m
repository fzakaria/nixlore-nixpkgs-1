From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Wed, 17 Jul 2024 04:16:47 +0000
Message-ID: <324462.rc1680381801@nixpkgs.nixlore.dev>
In-Reply-To: <324462.patch.98978743f31e@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.patch.98978743f31e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1680381801
X-GitHub-Login: JohnRTitor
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

```suggestion
    ++ lib.optionals (buildBluetooth || buildBluetoothLowEnergy) [ bluez ]
    ++ lib.optionals useLibFTDI [ libftdi1 ];
```

Let's not use `optional` here.
