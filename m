From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 20 Feb 2025 16:57:45 +0000
Message-ID: <375929.rc1964012387@nixpkgs.nixlore.dev>
In-Reply-To: <375929.patch.b2739281c048@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.patch.b2739281c048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1964012387
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
> @@ -31,17 +36,18 @@ stdenv.mkDerivation rec {
> [...]
>      # convert pcf font to otb
>      faketime -f "1970-01-01 00:00:01" \
> -    fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "${pcf}"
> +    fonttosfnt -g 2 -m 2 -v -o "unifont.otb" "${finalAttrs.pcf}"
>    '';
>  
>    installPhase = ''
>      # install otb fonts

```suggestion
  installPhase = ''
    runHook preInstall

    # install otb fonts
```
Also add `runHook postInstall` at the bottom.
