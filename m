From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ace: 7.0.11 -> 8.0.4
Date: Sun, 06 Jul 2025 00:04:39 +0000
Message-ID: <420816.rc2187851961@nixpkgs.nixlore.dev>
In-Reply-To: <420816.patch.92b00a6cefee@nixpkgs.nixlore.dev>
References: <420816@nixpkgs.nixlore.dev> <420816.patch.92b00a6cefee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420816#discussion_r2187851961
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yarp/package.nix b/pkgs/by-name/ya/yarp/package.nix
> @@ -4,26 +4,35 @@
> [...]
>      "-DYARP_COMPILE_UNMAINTAINED:BOOL=ON"
>      "-DCREATE_YARPC:BOOL=ON"
>      "-DCREATE_YARPCXX:BOOL=ON"
>      "-DCMAKE_INSTALL_LIBDIR=${placeholder "out"}/lib"
> +    # error: format not a string literal and no format arguments
> +    # yarp::os::Log(__FILE__, __LINE__, __YFUNCTION__, "", nullptr, (component)()).info(__VA_ARGS__)
> +    "-DCMAKE_CXX_FLAGS=-Wno-error=format-security"
>    ];

```suggestion
cmakeFlags = [
    (lib.cmakeOptionType "bool" "YARP_COMPILE_UNMAINTAINED" "ON")
    (lib.cmakeOptionType "bool" "CREATE_YARPC" "ON")
    (lib.cmakeOptionType "bool" "CREATE_YARPCXX" "ON")
    # error: format not a string literal and no format arguments
    # yarp::os::Log(__FILE__, __LINE__, __YFUNCTION__, "", nullptr, (component)()).info(__VA_ARGS__)
    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=format-security")
];
```

We can refactor this list and drop the unneeded `DCMAKE_INSTALL_LIBDIR`
