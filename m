From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix OpenGL dependencies
Date: Mon, 07 Jul 2025 17:24:36 +0000
Message-ID: <423076.rc2190681403@nixpkgs.nixlore.dev>
In-Reply-To: <423076.rc2188855006@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev> <423076.rc2188855006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076#discussion_r2190681403
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -44,6 +46,17 @@ flutter332.buildFlutterApplication (
>  
>      inherit targetFlutterPlatform;
>  
> +    # Provide OpenGL and PulseAudio for the Flutter application.
> +    extraWrapProgramArgs = ''
> +      --set LD_LIBRARY_PATH ${
> +        lib.makeLibraryPath [
> +          mesa

I found that the following works for me:
```
LD_LIBRARY_PATH=/nix/store/w4jg7b7f7kbq5c8xai4wzck3z1y34bih-mesa-25.1.5/lib/ fluffychat
```

(fluffychat from master nixpkgs.)

This is easier than using nixGL.

So this PR is not needed. I'll close it. Just want to ask if it makes sense to collect such workarounds somewhere in "docs"? So there is one place with Howto's for non-Nixos users.
