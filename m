From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docmost: init at 0.5.0
Date: Fri, 29 Nov 2024 07:33:40 +0000
Message-ID: <355762.rc1863073234@nixpkgs.nixlore.dev>
In-Reply-To: <355762.rc1857273909@nixpkgs.nixlore.dev>
References: <355762@nixpkgs.nixlore.dev> <355762.rc1857273909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355762#discussion_r1863073234
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docmost/bcrypt-lib.nix b/pkgs/by-name/do/docmost/bcrypt-lib.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  src = fetchzip {
> +    url = "https://github.com/kelektiv/node.bcrypt.js/releases/download/v${finalAttrs.version}/bcrypt_lib-v${finalAttrs.version}-napi-v3-${os}-${arch}-${libc}.tar.gz";
> +
> +    hash = hashes.${stdenv.hostPlatform.system};
> +  };
> +
> +  dontBuild = true;

Hmm.. maybe because it doesn't build for Darwin
```
npm error In file included from ../src/bcrypt_node.cc:3:
npm error In file included from /private/tmp/nix-build-bcrypt-lib-5.1.1.drv-0/source/node_modules/node-addon-api/napi.h:5:
npm error In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/functional:510:
npm error In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/__functional/bind.h:17:
npm error In file included from /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/tuple:1857:
npm error /nix/store/0m4n63p6lldjys591p2r5kbr87zcpfbz-libcxx-16.0.6-dev/include/c++/v1/new:355:14: error: no member named 'aligned_alloc' in the global namespace
npm error     return ::aligned_alloc(__alignment, __size > __rounded_size ? __size : __rounded_size);
npm error            ~~^
npm error 1 error generated.
npm error make: *** [bcrypt_lib.target.mk:131: Release/obj.target/bcrypt_lib/src/bcrypt_node.o] Error 1
```
