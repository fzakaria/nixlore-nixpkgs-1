From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Sat, 25 Jan 2025 10:04:30 +0000
Message-ID: <373107.rc1929516297@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921662005@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921662005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1929516297
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
> [...]
> +
> +  autoPatchcilIgnoreMissingDeps = [
> +    # libc is loaded in a different way, but it works without patchcil
> +    "c"
> +    "libc"
> +
> +    # Windows libraries
> +    "gdi32"

@corngood @AngryAnt I've implemented a crude system that tells the user which libraries *might* belong to other platforms:

```console
$ nix run github:GGG-KILLER/patchcil#patchcil-avalonia-sample -- --no-ignores
...
patchcil-auto failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing foo.so.1 bar.so etc.so`.
error: missing libraries: gdi32, kernel32, winspool.drv, user32, libc, c, Windows.UI.Composition, shell32, ntdll, clr, libAvaloniaNative
note: following libraries seem to be windows-only and **may** not be required: gdi32, kernel32, user32, shell32, ntdll

$ nix run github:GGG-KILLER/patchcil#patchcil-avalonia-sample -- --rid win-x64 --no-ignores
...
patchcil-auto failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing foo.so.1 bar.so etc.so`.
error: missing libraries: gdi32, kernel32, comdlg32.dll, winspool.drv, user32, shell32.dll, oleaut32.dll, libX11, libdl, libc, av_libGLESv2.dll, c, ole32.dll, libSkiaSharp, Kernel32.dll, libEGL.dll, libHarfBuzzSharp, api-ms-win-core-winrt-string-l1-1-0.dll, Windows.UI.Composition, coremessaging.dll, combase.dll, user32.dll, gdi32.dll, kernel32.dll, shell32, shcore.dll, opengl32.dll, msvcrt.dll, dwmapi.dll, ntdll, imm32.dll, Microsoft.DiaSymReader.Native.x86.dll, Microsoft.DiaSymReader.Native.amd64.dll, mscoree.dll, clr, libAvaloniaNative
note: following libraries seem to be unix-only and **may** not be required: libX11, libdl, libc, c

$ nix run github:GGG-KILLER/patchcil#patchcil-avalonia-sample -- --rid osx-arm64 --no-ignores
...
patchcil-auto failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing foo.so.1 bar.so etc.so`.
error: missing libraries: gdi32, kernel32, winspool.drv, user32, libobjc.dylib, libX11, libdl, libc, c, libSkiaSharp, libHarfBuzzSharp, Windows.UI.Composition, shell32, ntdll, clr, libAvaloniaNative
note: following libraries seem to be windows-only and **may** not be required: gdi32, kernel32, user32, shell32, ntdll
note: following libraries seem to be unix-only and **may** not be required: libX11, libdl, libc, c
```
