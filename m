From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: 1.1.0 -> 1.1.2; modernize derivation
Date: Sun, 16 Mar 2025 21:51:57 +0000
Message-ID: <390269.rc1997741124@nixpkgs.nixlore.dev>
In-Reply-To: <390269.patch.3066c999d2ac@nixpkgs.nixlore.dev>
References: <390269@nixpkgs.nixlore.dev> <390269.patch.3066c999d2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390269#discussion_r1997741124
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/universal-android-debloater/package.nix b/pkgs/by-name/un/universal-android-debloater/package.nix
> @@ -42,39 +44,44 @@ rustPlatform.buildRustPackage rec {
> [...]
>    '';
>  
> +  checkFlags = [ "--skip=core::config::tests::test_load_configuration_file" ];
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/uad-ng";
> +  versionCheckProgramArg = "--version";

```suggestion
  # no versionCheckHook, this is a GUI application
```
This check would always pass, since the version is gathered from the source directory name.
```
thread 'main' panicked at /build/universal-android-debloater-1.1.2-vendor/iced_winit-0.12.2/src/application.rs:119:10:
Create event loop: Os(OsError { line: 786, file: "/build/universal-android-debloater-1.1.2-vendor/winit-0.29.15/src/platform_impl/linux/mod.rs", error: Misc("neither WAYLAND_DISPLAY nor WAYLAND_SOCKET nor DISPLAY is set.") })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
