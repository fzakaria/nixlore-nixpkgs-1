From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 13:19:52 +0000
Message-ID: <263132.rc1370144454@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.a80fd73f3be9@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.a80fd73f3be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1370144454
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libusb-package/default.nix b/pkgs/development/python-modules/libusb-package/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  ];
> +
> +  # Symlink the system libusb instead of building it
> +  postInstall = ''
> +    pushd "$out/${python.sitePackages}/libusb_package"
> +    rm -f libusb-1.0.so
> +    ln -s ${libusb1}/lib/libusb-1.0.so libusb-1.0.so
> +    popd

The `pushd` and `popd` seems a little unnecessary when you could just work with the path directly

 ```suggestion
    rm -f "$out/${python.sitePackages}/libusb_package/libusb-1.0.so"
    ln -s "${libusb1}/lib/libusb-1.0.so" "$out/${python.sitePackages}/libusb_package/libusb-1.0.so"
```
