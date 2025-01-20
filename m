From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 13:08:45 +0000
Message-ID: <373107.rc1922380407@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921665599@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921665599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922380407
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
> @@ -56,19 +59,43 @@ buildDotnetModule rec {
>      # Dependencies of nuget packages w/ native binaries
>      (lib.getLib stdenv.cc.cc)
>      fontconfig
> +
> +    # autoPatchcil
> +    glibc # libdl
> +    gtk3 # libglib-2.0.so.0 libgobject-2.0.so.0 libgtk-3.so.0 libgdk-3.so.0
> +    libGL # libGL.so.1

But if we patch a library  (e.g. avalonia) at the source (nuget package), it'll use the patched version everywhere.  It might need to use it during build, for example.

And then downstream users don't have to worry about patching it again...

Also, I think this package had more in the `runtimeDeps` than was needed.  Some should have already been taken care of by overrrides:

```
  "Avalonia.X11" =
    package:
    package.overrideAttrs (
      old:
      lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
        setupHook = writeText "setupHook.sh" ''
          prependToVar dotnetRuntimeDeps \
            "${lib.getLib libICE}" \
            "${lib.getLib libSM}" \
            "${lib.getLib libX11}"
        '';
      }
    );
```
