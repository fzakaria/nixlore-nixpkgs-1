From: "hakan-demirli" <hakan-demirli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] surfer: init at v0.2.0
Date: Sun, 07 Jul 2024 00:04:03 +0000
Message-ID: <324637.rc1667496810@nixpkgs.nixlore.dev>
In-Reply-To: <324637.rc1667496082@nixpkgs.nixlore.dev>
References: <324637@nixpkgs.nixlore.dev> <324637.rc1667496082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324637#discussion_r1667496810
X-GitHub-Login: hakan-demirli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    stdenv.cc.cc.libgcc
> +  ];
> +
> +  runtimeDependencies = [
> +    openssl
> +    wayland
> +    libxkbcommon
> +    libGL

When I remove `wayland` and `libxkbcommon` from runtimeDependencies and run surfer, I get
```
event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib))
```
Alternative is to set
 `          LD_LIBRARY_PATH = "${lib.makeLibraryPath buildInputs}";`
 which is worse imo.

Or adding this:
```nix
  RUSTFLAGS = map (a: "-C link-arg=${a}") [
      "-Wl,--push-state,--no-as-needed"
      "-lwayland-client"
      "-lxkbcommon"
      "-Wl,--pop-state"
  ];
```

Error originates from the [winit](https://github.com/rust-windowing/winit/issues/3244) rust crate.
