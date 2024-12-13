From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nextcloud: add recognize app
Date: Fri, 13 Dec 2024 09:56:51 +0000
Message-ID: <333545.rc1883667258@nixpkgs.nixlore.dev>
In-Reply-To: <333545.rc1880528738@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev> <333545.rc1880528738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545#discussion_r1883667258
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
> @@ -0,0 +1,136 @@
> [...]
> +    # Install tfjs dependency
> +    export CPPFLAGS="-I${nodejs}/include/node -Ideps/include"
> +    cd node_modules/@tensorflow/tfjs-node
> +    node-pre-gyp install --prefer-offline --build-from-source --nodedir=${nodejs}/include/node
> +    cd -
> +
> +    # Test tfjs returns exit code 0
> +    ${nodejs}/bin/node src/test_libtensorflow.js

`nodejs` still needs to be moved to `nativeBuildInputs`.
