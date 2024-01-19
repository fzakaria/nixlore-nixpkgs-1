From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Fri, 19 Jan 2024 15:39:44 +0000
Message-ID: <281128.rc1459220120@nixpkgs.nixlore.dev>
In-Reply-To: <281128.rc1452770722@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev> <281128.rc1452770722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#discussion_r1459220120
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -1,39 +1,145 @@
> [...]
> +    "test_application_base_ResNet50V2_channels_last"
> +    "test_application_base_VGG16_channels_last"
> +    "test_application_base_VGG19_channels_last"
> +    "test_application_base_Xception_channels_last"
>    ];
>  
> -  # Couldn't get tests working
> +  # Multiple package conflicts

If I set `doCheck = true;` in the main derivation, I get:
```
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'grpcio': 
        grpcio 1.60.0 (/nix/store/f7ycslpfvcf3kafiyz3fwpq3wblkwvgm-python3.11-grpcio-1.60.0/lib/python3.11/site-packages/grpcio-1.60.0.dist-info)
        grpcio 1.60.0 (/nix/store/74pwwrlya6pzxvawvrjwhn5gjcd41pbd-python3.11-grpcio-1.60.0/lib/python3.11/site-packages/grpcio-1.60.0.dist-info)
Found duplicated packages in closure for dependency 'protobuf': 
        protobuf 4.21.12 (/nix/store/fpcpf3fs5dbn0g3inkm2gl1zxk13d123-python3.11-protobuf-4.21.12/lib/python3.11/site-packages/protobuf-4.21.12.dist-info)
        protobuf 4.24.4 (/nix/store/gknbg49nip7j60a53ch5g1b0hbxvqrhi-python3.11-protobuf-4.24.4/lib/python3.11/site-packages/protobuf-4.24.4.dist-info)
Found duplicated packages in closure for dependency 'tensorboard': 
        tensorboard 2.15.1 (/nix/store/nc14v4y90qq0dnkd7w0h2z0qww8n2a09-python3.11-tensorboard-2.15.1/lib/python3.11/site-packages/tensorboard-2.15.1.dist-info)
        tensorboard 2.15.1 (/nix/store/5k9zm168mdh2myiqhjzk3g66s6d5d7gc-python3.11-tensorboard-2.15.1/lib/python3.11/site-packages/tensorboard-2.15.1.dist-info)
Found duplicated packages in closure for dependency 'tensorboard_plugin_profile': 
        tensorboard_plugin_profile 2.11.1 (/nix/store/fbz0xbc0ld6fyj98a94clqy23qiw2a05-python3.11-tensorboard_plugin_profile-2.11.1/lib/python3.11/site-packages/tensorboard_plugin_profile-2.11.1.dist-info)
        tensorboard_plugin_profile 2.11.1 (/nix/store/x5z9hg5z0yfwbbxbhp43qkx938k0szrd-python3.11-tensorboard_plugin_profile-2.11.1/lib/python3.11/site-packages/tensorboard_plugin_profile-2.11.1.dist-info)
```
