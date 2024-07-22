From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 22 Jul 2024 08:15:04 +0000
Message-ID: <326623.rc1686152976@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1686081969@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1686081969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1686152976
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +    ./patches/0001-customizable-asio-path.patch
> +    ./patches/0002-customizable-installation-paths.patch
> +  ];
> +
> +  postPatch = ''
> +    echo '#define OPENVPN_VERSION "3.git:unknown:unknown"' > ./src/build-version.h
> +    echo '#define PACKAGE_GUIVERSION "${builtins.replaceStrings ["_"] [":"] version}_{unknown}__s"' >> ./src/build-version.h
> +    echo '#define PACKAGE_NAME "openvpn3-linux"' >> ./src/build-version.h

Just pushed a one-liner ammend-commit 641d1d9b0abbb45865cfc9d974b66f0bbbe4daa9 removing redundant braces around `unknown`
