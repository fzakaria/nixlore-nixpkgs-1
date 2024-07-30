From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Tue, 30 Jul 2024 16:19:12 +0000
Message-ID: <326623.rc1697240244@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693659810@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693659810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1697240244
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    echo '#define OPENVPN_VERSION "3.git:unknown:unknown"' > ./src/build-version.h
> +    echo '#define PACKAGE_GUIVERSION "${builtins.replaceStrings ["_"] [":"] version}_unknown__s"' >> ./src/build-version.h
> +    echo '#define PACKAGE_NAME "openvpn3-linux"' >> ./src/build-version.h
> +
> +    patchShebangs ** /*.py ** /*.sh \

UPD: I've actualized the call to `patchShebangs`, now only patches files which actually need it
