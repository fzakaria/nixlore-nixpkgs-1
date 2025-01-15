From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyscraper: init at 3.14.0
Date: Wed, 15 Jan 2025 14:33:12 +0000
Message-ID: <319150.rc1916761726@nixpkgs.nixlore.dev>
In-Reply-To: <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
References: <319150@nixpkgs.nixlore.dev> <319150.patch.8e0d80f9e024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319150#discussion_r1916761726
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
> @@ -22,6 +28,17 @@ stdenv.mkDerivation (finalAttrs: {
>      qt5.qmake
>    ];
>  
> +  patchPhase = lib.optional xdg ''
> +    runHook prePatch
> +    substituteInPlace skyscraper.pro --replace "#DEFINES+=XDG" "DEFINES+=XDG"
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = lib.optionalString xdg ''
    substituteInPlace skyscraper.pro --replace-fail "#DEFINES+=XDG" "DEFINES+=XDG"
  '';
```
Also the parameter would usually be called `enableXdg`.
