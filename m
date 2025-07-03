From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oklch-color-picker: init at 2.2.1
Date: Thu, 03 Jul 2025 10:19:51 +0000
Message-ID: <419020.rc2182418689@nixpkgs.nixlore.dev>
In-Reply-To: <419020.rc2182050620@nixpkgs.nixlore.dev>
References: <419020@nixpkgs.nixlore.dev> <419020.rc2182050620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419020#discussion_r2182418689
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ok/oklch-color-picker/package.nix b/pkgs/by-name/ok/oklch-color-picker/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "oklch-color-picker";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-tPYxcZghGR1YZl1bwoDDIBmbTVGuksCpfgLYwG+k4Ws=";
> +  };
> +
> +  cargoHash = "sha256-tdIkvBYKfcbCYXhDbIwXNNbNb4X32uBwDh3mAyqt/IM=";
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];

If I don't use this part, I get this when running the program:

```
./oklch-color-picker

thread 'main' panicked at src/main.rs:69:6:
called `Result::unwrap()` on an `Err` value: WinitEventLoop(Os(OsError { line: 89, file: "/build/oklch-color-picker-2.2.1-vendor/winit-0.30.11/src/platform_impl/linux/wayland/event_loop/mod.rs", error: WaylandError(Connection(NoWaylandLib)) }))
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

I can see other people having the same issue with the program's dependency `egui`:

- https://github.com/emilk/egui/issues/2486
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/gp/gpustat/package.nix
- https://github.com/emilk/egui/discussions/1587
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/hy/hyperspeedcube/package.nix

not sure which way is better but I can see everyone is targetting Linux.

This way also works:

```nix
  nativeBuildInputs = [ makeWrapper ];

  runtimeDependencies = [
    wayland
    libxkbcommon
    libGL
  ];

  # Wrap the program in a script that sets the LD_LIBRARY_PATH environment variable
  # so that it can find the shared libraries it depends on. This is currently a
  # requirement for running Rust programs that depend on `egui` within a Nix environment.
  # https://github.com/emilk/egui/issues/2486
  postFixup = ''
    wrapProgram $out/bin/oklch-color-picker \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.runtimeDependencies}:/run/opengl-driver/lib"
  '';
```
Could you recommend a way between patchElf and LD_LIBRARY_PATH?
I suppose I'll add the broken on Darwin then:

```nix
broken = stdenv.hostPlatform.isDarwin;
```
