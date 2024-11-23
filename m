From: "jmickelin" <jmickelin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prusa-slicer: 2.8.0 -> 2.8.1
Date: Sat, 23 Nov 2024 19:13:43 +0000
Message-ID: <358215.c2495625578@nixpkgs.nixlore.dev>
In-Reply-To: <358215@nixpkgs.nixlore.dev>
References: <358215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358215#issuecomment-2495625578
X-GitHub-Login: jmickelin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through your patch, it seems you arrived at pretty much the same conclusions, although we solved them differently: Disabling the broken `FindEigen3` module, adding the right include directories for `dbus-1` and fixing the linking issues with `boost`, and then linking to `OpenSSL` as per the patches in the previous version. 

For the `boost` one, note that using `BOOST_LOG_DYN_LINK` just happens to solve the error by chance (I think because it's deferring the compile-time linking to runtime, where the `.so` is available), and that the main cause is that CMake just isn't aware that the libraries are needed in some of the files. For the record, Nix has an easier method to define such flags: Rather than patching the CMake files, you can add it to `cmakeFlags` in the derivation:

```
  cmakeFlags = ... ++ [ "-DCMAKE_CXX_FLAGS=-DBOOST_LOG_DYN_LINK" ];
```

I also suggest we turn off building of tests:

```
  cmakeFlags = ... ++ [ "-DSLIC3R_BUILD_TESTS=0" ];
```

This is what the derivation for e.g. `bambu-studio` is doing: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/bambu-studio/default.nix#L156
