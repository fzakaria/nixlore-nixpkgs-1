From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Fri, 26 Jul 2024 23:09:38 +0000
Message-ID: <326623.rc1693681644@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693659810@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693659810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693681644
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

This was part of the original `openvpn3` (when it rested in `pkgs/tools`) thus I have kept it as-is, but I will do a re-check.
