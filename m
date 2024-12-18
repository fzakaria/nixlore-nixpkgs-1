From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Wed, 18 Dec 2024 10:51:07 +0000
Message-ID: <366067.rc1890030580@nixpkgs.nixlore.dev>
In-Reply-To: <366067.patch.7bf295f2f844@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev> <366067.patch.7bf295f2f844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#discussion_r1890030580
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/formula/package.nix b/pkgs/by-name/fo/formula/package.nix
> @@ -29,12 +31,12 @@ buildDotnetModule rec {
>        ''
>      else
>        lib.optionalString stdenv.hostPlatform.isDarwin ''

```diff
-      lib.optionalString stdenv.hostPlatform.isDarwin ''
+      lib.optionalString stdenvNoCC.isDarwin ''
```

Same thing with a few lines above.

And the `if isLinux then "linux commands" else optionString isDarwin "darwin commands"` pattern feels weird, what about this instead?

```nix
  postFixup =
    lib.optionalString stdenvNoCC.isLinux ''
      mv $out/bin/CommandLine $out/bin/formula
    ''
    + lib.optionalString stdenvNoCC.isDarwin ''
      makeWrapper ${dotnetCorePackages.runtime_8_0}/bin/dotnet $out/bin/formula \
        --add-flags "$out/lib/formula-dotnet/CommandLine.dll" \
        --prefix DYLD_LIBRARY_PATH : $out/lib/formula-dotnet/runtimes/macos/native
    '';
```
