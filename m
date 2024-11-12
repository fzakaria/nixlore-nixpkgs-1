From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zap: add .desktop
Date: Tue, 12 Nov 2024 21:30:31 +0000
Message-ID: <355282.rc1838798534@nixpkgs.nixlore.dev>
In-Reply-To: <355282.patch.63c3362dc1ff@nixpkgs.nixlore.dev>
References: <355282@nixpkgs.nixlore.dev> <355282.patch.63c3362dc1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355282#discussion_r1838798534
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zap/package.nix b/pkgs/by-name/za/zap/package.nix
> @@ -8,6 +15,18 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
>    };
>  
> +  desktopItem = makeDesktopItem {
> +    name = "zap";
> +    exec = pname;

We usually never re-use `pname`.

```suggestion
    exec = "zap";
```
