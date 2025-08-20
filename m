From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.4.1 -> 2.5.0
Date: Wed, 20 Aug 2025 15:39:19 +0000
Message-ID: <421920.rc2288568560@nixpkgs.nixlore.dev>
In-Reply-To: <421920.patch.c0d7f1f4aebd@nixpkgs.nixlore.dev>
References: <421920@nixpkgs.nixlore.dev> <421920.patch.c0d7f1f4aebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421920#discussion_r2288568560
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -8,6 +8,7 @@
>    fuse3,
>    lzip,
>    patch,
> +  protobuf_27,

It looks like this isn't building:

```
nix-build . -A protobuf_27

... cmake stuff

-- Configuring done (1.7s)
CMake Error at cmake/libprotobuf-lite.cmake:30 (target_link_libraries):
  Target "libprotobuf-lite" links to:

    absl::if_constexpr

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  CMakeLists.txt:303 (include)
```

https://logs.ofborg.org/?key=nixos/nixpkgs.421920&attempt_id=3102e791-f5ea-40d3-87c1-3990d1bed2f1
