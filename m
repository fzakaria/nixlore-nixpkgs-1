From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: fix OpenGL dependencies
Date: Mon, 07 Jul 2025 02:39:18 +0000
Message-ID: <423076.rc2188855006@nixpkgs.nixlore.dev>
In-Reply-To: <423076.patch.6564a1f26b17@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev> <423076.patch.6564a1f26b17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076#discussion_r2188855006
X-GitHub-Login: Aleksanaa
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

Unsure about this one. Should it be `libGL`? I know some opengl applications don't work outside of NixOS (`nixgl` is a workaround). Also depending on mesa directly seems to be an anti-pattern now, see https://github.com/NixOS/nixpkgs/pull/383432
