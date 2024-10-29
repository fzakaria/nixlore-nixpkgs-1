From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: 0.81.1 -> 0.82.0
Date: Tue, 29 Oct 2024 17:42:10 +0000
Message-ID: <352069.rc1821293105@nixpkgs.nixlore.dev>
In-Reply-To: <352069.patch.18217ad908a0@nixpkgs.nixlore.dev>
References: <352069@nixpkgs.nixlore.dev> <352069.patch.18217ad908a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352069#discussion_r1821293105
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -90,7 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  outputs = [ "out" "man" ];
> +  outputs = [
> +    "out"
> +    "man"
> +  ];
>  
>    postInstall = ''
>      install -Dm644 $src/contrib/linux/dosbox-staging.desktop $out/share/applications/

```suggestion
    install -Dm644 $src/contrib/linux/org.dosbox-staging.dosbox-staging.desktop $out/share/applications/
```
Desktop file was changed to this. https://github.com/dosbox-staging/dosbox-staging/blob/main/contrib/linux/org.dosbox-staging.dosbox-staging.desktop
