From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradle: auto-detect native version and patch file-events
Date: Tue, 13 Feb 2024 20:49:50 +0000
Message-ID: <277721.rc1488557117@nixpkgs.nixlore.dev>
In-Reply-To: <277721.rc1487899527@nixpkgs.nixlore.dev>
References: <277721@nixpkgs.nixlore.dev> <277721.rc1487899527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277721#discussion_r1488557117
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -78,18 +78,36 @@ rec {
> [...]
> +          jar cf native-platform-linux-${arch}$variant-''${nativeVersion}.jar .
> +          mv native-platform-linux-${arch}$variant-''${nativeVersion}.jar $out/lib/gradle/lib/
>            popd
>          done
>  
> +        # The file-events library _seems_ to follow the native-platform version, but
> +        # we won’t assume that.
> +        fileEventsJar=$(basename $(ls -1 $out/lib/gradle/lib/file-events-*.jar | grep -Ev '.-(linux|osx|freebsd|windows)-'))

Added a helper and switched to using autoPatchelf, since it does exactly what we need here.
