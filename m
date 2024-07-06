From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: add gapps hook to fix crashing when opening file picker
Date: Sat, 06 Jul 2024 13:54:33 +0000
Message-ID: <324909.rc1667370827@nixpkgs.nixlore.dev>
In-Reply-To: <324909.patch.8d3dcbe3915b@nixpkgs.nixlore.dev>
References: <324909@nixpkgs.nixlore.dev> <324909.patch.8d3dcbe3915b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324909#discussion_r1667370827
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -81,7 +82,7 @@ stdenv.mkDerivation {
>      (lib.cmakeBool "USE_FAUDIO" faudioSupport)
>    ];
>  
> -  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook ];
> +  nativeBuildInputs = [ cmake pkg-config git wrapQtAppsHook wrapGAppsHook3 ];

The executable is wrapped twice. You need to have one absorb the other, for example:

```nix
  dontWrapGApps = true;

  preFixup = ''
    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
  '';

```
