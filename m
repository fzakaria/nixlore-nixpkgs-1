From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.fetchNupkg: override avalonia to include upstream fix
Date: Sun, 08 Sep 2024 12:57:58 +0000
Message-ID: <340493.rc1749224326@nixpkgs.nixlore.dev>
In-Reply-To: <340493.patch.c8a0f01473bc@nixpkgs.nixlore.dev>
References: <340493@nixpkgs.nixlore.dev> <340493.patch.c8a0f01473bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340493#discussion_r1749224326
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -17,6 +17,41 @@
> [...]
> +      old:
> +      let
> +        # These versions have a runtime error when built with `dotnet publish --no-build`
> +        # When attempting to draw a window, Avalonia will throw "No precompiled XAML found"
> +        #
> +        # Introduced in https://github.com/AvaloniaUI/Avalonia/pull/13840
> +        # Fixed by https://github.com/AvaloniaUI/Avalonia/pull/16835
> +        affectedVersions = [

We can use `lib.versionAtLeast` and `lib.versionOlder` instead of listing all of them.
