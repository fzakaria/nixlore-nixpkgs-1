From: "cupcakearmy" <cupcakearmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Mon, 13 Jan 2025 13:51:06 +0000
Message-ID: <339576.c2587159797@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-2587159797
X-GitHub-Login: cupcakearmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone who gets stuck with an error similar to: `error: implicit instantiation of undefined template 'std::char_traits<unsigned char>'`
>
> This is caused by libcxx removing the std::char_traits template in v19 (default used by stdenv)
>
> The simple fix is to create an overlay to use llvm 18 and cc 18: `nixpkgs.overlays = [ (final: prev: { bitwarden-cli = prev.bitwarden-cli.overrideAttrs (oldAttrs: { nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ prev.llvmPackages_18.stdenv.cc ]; stdenv = prev.llvmPackages_18.stdenv; }); }) ];`

That did not solve it for me unfortunately. Still links/uses `libcxx-19.1.5-dev/`
```
error: builder for '/nix/store/66j2p8qqkrqk5w7b453sy6d2s0cdqgg3-bitwarden-cli-2024.12.0.drv' failed with exit code 1;
       last 25 log lines:
       > npm error       |     ^
       > npm error /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/string:3304:5: note: in instantiation of member function 'std::basic_string<unsigned char>::__erase_to_end' requested here
       > npm error  3304 |     __erase_to_end(__n);
       > npm error       |     ^
       > npm error /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/string:1303:84: note: in instantiation of member function 'std::basic_string<unsigned char>::resize' requested here
       > npm error  1303 |   _LIBCPP_HIDE_FROM_ABI _LIBCPP_CONSTEXPR_SINCE_CXX20 void resize(size_type __n) { resize(__n, value_type()); }
       > npm error       |                                                                                    ^
       > npm error ../argon2.cpp:29:14: note: in instantiation of member function 'std::basic_string<unsigned char>::resize' requested here
       > npm error    29 |         hash.resize(hash_length);
       > npm error       |              ^
       > npm error /nix/store/0nhi47d5ip48wprxnava6vv973zzzndf-libcxx-19.1.5-dev/include/c++/v1/__fwd/string.h:23:29: note: template is declared here
       > npm error    23 | struct _LIBCPP_TEMPLATE_VIS char_traits;
       > npm error       |                             ^
       > npm error 9 errors generated.
       > npm error make: *** [argon2.target.mk:138: Release/obj.target/argon2/argon2.o] Error 1
       > npm error gyp ERR! build error
       > npm error gyp ERR! stack Error: `make` failed with exit code: 2
       > npm error gyp ERR! stack at ChildProcess.<anonymous> (/private/tmp/nix-build-bitwarden-cli-2024.12.0.drv-0/source/node_modules/node-gyp/lib/build.js:216:23)
       > npm error gyp ERR! System Darwin 24.2.0
       > npm error gyp ERR! command "/nix/store/q49zbi0pzjhg4zn085h9hyz9m1k3hvpb-nodejs-20.18.1/bin/node" "/private/tmp/nix-build-bitwarden-cli-2024.12.0.drv-0/source/node_modules/node-gyp/bin/node-gyp.js" "rebuild"
       > npm error gyp ERR! cwd /private/tmp/nix-build-bitwarden-cli-2024.12.0.drv-0/source/node_modules/argon2
       > npm error gyp ERR! node -v v20.18.1
       > npm error gyp ERR! node-gyp -v v10.2.0
       > npm error gyp ERR! not ok
       > npm error A complete log of this run can be found in: /private/tmp/nix-build-bitwarden-cli-2024.12.0.drv-0/cache/_logs/2025-01-13T13_49_10_822Z-debug-0.log
       For full logs, run 'nix log /nix/store/66j2p8qqkrqk5w7b453sy6d2s0cdqgg3-bitwarden-cli-2024.12.0.drv'.
```
