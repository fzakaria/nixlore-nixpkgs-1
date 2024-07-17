From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brainflow: init at 5.12.1
Date: Wed, 17 Jul 2024 13:35:40 +0000
Message-ID: <324462.rc1681069325@nixpkgs.nixlore.dev>
In-Reply-To: <324462.rc1680381801@nixpkgs.nixlore.dev>
References: <324462@nixpkgs.nixlore.dev> <324462.rc1680381801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324462#discussion_r1681069325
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

Usually in `nixpkgs`, people have been moving away from `lib.optional`, because if you accidentally use `[ example ]` for example in `buildInputs`, the value does not get merged and you end up with a nested list.
