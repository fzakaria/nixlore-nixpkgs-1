From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] delineate: init at 0.1.0
Date: Wed, 05 Feb 2025 19:30:15 +0000
Message-ID: <378882.rc1943556077@nixpkgs.nixlore.dev>
In-Reply-To: <378882.rc1943522301@nixpkgs.nixlore.dev>
References: <378882@nixpkgs.nixlore.dev> <378882.rc1943522301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378882#discussion_r1943556077
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/delineate/package.nix b/pkgs/by-name/de/delineate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  buildInputs = [
> +    appstream
> +    cargo
> +    cmake
> +    gtksourceview5
> +    libadwaita
> +    rustc

I need `rustc` at least in `nativeBuildInputs` otherwise I get

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xqgj67ly87bfd1vkn6blqxj8dlj4nil6-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/cargo-deps-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0 --libdir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/lib --libexecdir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/libexec --bindir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/bin --sbindir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/sbin --includedir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/include --mandir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/share/man --infodir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/share/info --localedir=/nix/store/7qp72n5zsxh2vrkjrwijz7r76pjpmwzm-delineate-0.1.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
The Meson build system
Version: 1.6.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: delineate
Project version: 0.1.0

meson.build:1:0: ERROR: Unknown compiler(s): [['rustc']]
The following exception(s) were encountered:
Running `rustc --version` gave "[Errno 2] No such file or directory: 'rustc'"

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
