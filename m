From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Fri, 19 Jan 2024 03:05:30 +0000
Message-ID: <278108.rc1458232576@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1458232576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    cp -R "usr/share" "$out/share"
> +
> +    patchelf \
> +      --add-needed libICE.so.6 \
> +      --add-needed libSM.so.6 \
> +      --add-needed libX11.so.6 \
> +      --add-needed libXcursor.so.1 \
> +      "$out/lib/lunacy/Lunacy"

```suggestion
```
this can be removed and then add:
```nix
  runtimeDependencies = [
    libICE
    libSM
    libX11
    libXcursor
  ];
```
[somewhere](https://github.com/NixOS/nixpkgs/pull/278108/files#r1458251599)
