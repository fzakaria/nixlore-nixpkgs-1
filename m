From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Wed, 11 Dec 2024 07:44:30 +0000
Message-ID: <355762.rc1879517847@nixpkgs.nixlore.dev>
In-Reply-To: <355762.rc1863557212@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.rc1863557212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1879517847
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
> @@ -0,0 +1,49 @@
> [...]
> +    node-pre-gyp
> +  ];
> +
> +  npmBuildScript = "install";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    node-pre-gyp install --build-from-source

Upstream uses https://github.com/prebuild/node-gyp-build to manage its native library, which supports overriding the path to the prebuilt library using `${name}_PREBUILD` (see https://github.com/prebuild/node-gyp-build/blob/6822ec52423a2b3ed48ef8960a9fe05902e9e1a3/node-gyp-build.js#L30). You can therefore utilize the tool `prebuildify` from the same vendor to build the native library, and then define `env.BCRYPT_PREBUILD` in the main derivation to point to it. For reference, upstream uses prebuildify too: https://github.com/kelektiv/node.bcrypt.js/blob/d8195c6c4bb170b3b2ee2d04047a60fda80aa091/package.json#L30
