From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison: 2.53.2 -> 2.53.4
Date: Fri, 23 Feb 2024 22:07:50 +0000
Message-ID: <290078.rc1501221225@nixpkgs.nixlore.dev>
In-Reply-To: <290078.patch.f844dad6ee0a@nixpkgs.nixlore.dev>
References: <290078@nixpkgs.nixlore.dev> <290078.patch.f844dad6ee0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290078#discussion_r1501221225
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
> @@ -2,50 +2,37 @@
> [...]
> +    ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook ];
> +  buildInputs = lib.optionals enableX11 [ gsettings-desktop-schemas ocamlPackages.lablgtk3 ];
>  
> -  preInstall = ''
> -    mkdir -p $out/bin
> -  '';
> +  makeFlags = [ "PREFIX=$(out)" ]
> +    ++ lib.optional (!ocamlPackages.ocaml.nativeCompilers) "NATIVE=false";

```suggestion
    ++ lib.optionals (!ocamlPackages.ocaml.nativeCompilers) [ "NATIVE=false" ];
```
