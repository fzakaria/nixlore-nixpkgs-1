From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 15:49:31 +0000
Message-ID: <373107.rc1922596276@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921662005@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921662005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1922596276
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

Honestly, I don't like the overrides system. Libraries change between versions, have different code and it has already caused problems. Avalonia itself requires one extra native library depending on the version.
Trying to automagically make them invisible to the maintainer is more effort than it is worth in my opinion. The maintainer should be aware of it and have to deal with it.
Sure, this isn't an issue in native programs but that's because their libraries are built in nixpkgs. If we want to have the same then we should have them built in nixpkgs as well, otherwise it uses autopatchelf like native libraries do.
