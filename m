From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Thu, 31 Oct 2024 03:44:02 +0000
Message-ID: <350177.rc1823738181@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1821794025@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1821794025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1823738181
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    mkdir --parents "$out"
> +    cp --recursive * "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    patchelf \

I've found two other packages referencing Unity, and both use `patchelf`:

- https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/clonehero/default.nix
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ya/yarg/package.nix

When using `autoPatchelf` the build succeeds but the runtime hangs at this point:

```console
❯ ~/nixpkgs/result/DaggerfallUnity.x86_64 
Mono path[0] = '/nix/store/c9xzmqidbp72ph54vf3i9rzhbapd6sv4-daggerfall-unity-1.1.1/DaggerfallUnity_Data/Managed'
Mono config path = '/nix/store/c9xzmqidbp72ph54vf3i9rzhbapd6sv4-daggerfall-unity-1.1.1/DaggerfallUnity_Data/MonoBleedingEdge/etc'
Preloaded 'lib_burst_generated.so'
Desktop is 0 x 0 @ 0 Hz
```
