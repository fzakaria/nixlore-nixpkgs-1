From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rose-pine-cursor: init at 1.1.0
Date: Sat, 10 Feb 2024 18:33:49 +0000
Message-ID: <287612.rc1485213497@nixpkgs.nixlore.dev>
In-Reply-To: <287612.patch.d444ffff4912@nixpkgs.nixlore.dev>
References: <287612@nixpkgs.nixlore.dev> <287612.patch.d444ffff4912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287612#discussion_r1485213497
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rose-pine-cursor/package.nix b/pkgs/by-name/ro/rose-pine-cursor/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/icons
> +    cp -R BreezeX-RosePine-Linux $out/share/icons/
> +    cp -R BreezeX-RosePineDawn-Linux $out/share/icons/
> +  '';

`runHook` should be used in phases like this one. If a user wants to override this package to add a `preInstall` or `postInstall` phase, then that phase will be called if it exists.
```suggestion
  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons
    cp -R BreezeX-RosePine-Linux $out/share/icons/
    cp -R BreezeX-RosePineDawn-Linux $out/share/icons/
    runHook postInstall
  '';
```
