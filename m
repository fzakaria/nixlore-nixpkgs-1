From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tana: init at 1.0.15
Date: Tue, 12 Mar 2024 13:51:24 +0000
Message-ID: <292527.rc1521503835@nixpkgs.nixlore.dev>
In-Reply-To: <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
References: <292527@nixpkgs.nixlore.dev> <292527.patch.6893d06d3e80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292527#discussion_r1521503835
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +  ];
> +
> +  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") glLibs ++ [ "${placeholder "out"}/lib/tana" ];

```suggestion
  appendRunpaths = map (pkg: "${lib.getLib pkg}/lib") (glLibs ++ [ stdenv.cc.cc stdenv.cc.libc ])
  ++ [ "${placeholder "out"}/lib/tana" ];
```

running `ldd tata` shows
```console
       libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007f9ed6b79000)
        libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007f9ed6b74000)
        libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f9eca42d000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f9eca000000)
```
adding `stdenv.cc.cc stdenv.cc.libc` fixes that.
