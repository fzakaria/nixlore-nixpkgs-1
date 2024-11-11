From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] upscaler: init at 1.4.0 (and dependencies)
Date: Mon, 11 Nov 2024 12:02:42 +0000
Message-ID: <327919.rc1836566138@nixpkgs.nixlore.dev>
In-Reply-To: <327919.patch.6883507e9d10@nixpkgs.nixlore.dev>
References: <327919@nixpkgs.nixlore.dev> <327919.patch.6883507e9d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327919#discussion_r1836566138
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vulkan/default.nix b/pkgs/development/python-modules/vulkan/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ];
> +
> +  # Not needed as we already patched pysdl2 with our SDL path
> +  pythonRemoveDeps = [ "pysdl2-dll" ];
> +
> +  pythonImportsCheck = [ "vulkan" ];
> +
> +  meta = {

Please set platforms = linux or fix:
```
       >   File "/nix/store/cydssrg9054ysy6yjkvqz4cf51jncl2a-python3.12-vulkan-1.3.275.1/lib/python3.12/site-packages/vulkan/__init__.py", line 1, in <module>
       >     from vulkan._vulkan import * # noqa
       >     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/cydssrg9054ysy6yjkvqz4cf51jncl2a-python3.12-vulkan-1.3.275.1/lib/python3.12/site-packages/vulkan/_vulkan.py", line 111, in <module>
       >     raise OSError('Cannot find Vulkan SDK version. Please ensure that it is '
       > OSError: Cannot find Vulkan SDK version. Please ensure that it is installed and that the <sdk_root>/<version>/lib/ folder is in the library path
```
