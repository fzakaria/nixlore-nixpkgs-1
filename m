From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtrawldb: init at 0.1-3
Date: Tue, 11 Mar 2025 14:12:51 +0000
Message-ID: <388642.rc1989379607@nixpkgs.nixlore.dev>
In-Reply-To: <388642.rc1987630956@nixpkgs.nixlore.dev>
References: <388642@nixpkgs.nixlore.dev> <388642.rc1987630956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388642#discussion_r1989379607
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtrawldb/package.nix b/pkgs/by-name/li/libtrawldb/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p $out
> +    meson install --destdir $out
> +    ninja
> +    mkdir -p $out/lib
> +    cp -r $out/usr/lib $out
> +    cp -r $out/nix/store/*/* $out
> +    rm -rf $out/nix
> +  '';

Without the installPhase : 
```
       > PermissionError: [Errno 13] Permission denied: '/usr'
       >
       > ERROR: Unhandled python OSError. This is probably not a Meson bug, but an issue with your build environment.
```
And Using only `mesonInstallFlags = [
    "--destdir=${placeholder "out"}"
  ];` replacing all of installPhase the following is resulted
```
result
├── nix
│   └── store
│       └── n8l8yj4v4v2jbkyhgddinw0w160gr23c-libtrawldb-0.1-3
│           ├── include
│           │   └── trawldb
│           │       ├── client_api.h
│           │       └── config_manager.h
│           └── lib
│               ├── libtrawl-client.so -> libtrawl-client.so.0
│               ├── libtrawl-client.so.0 -> libtrawl-client.so.0.1
│               └── libtrawl-client.so.0.1
└── usr
    └── lib
        └── pkgconfig
            └── trawldb-0.pc
```
I tried to search on nix discourse for a similar problem but didn't find anything. It would be helpful if you could suggest some changes to fix this or any related links I can refer. Thanks
