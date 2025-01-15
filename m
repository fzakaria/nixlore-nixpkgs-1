From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Wed, 15 Jan 2025 12:39:08 +0000
Message-ID: <369375.rc1916570336@nixpkgs.nixlore.dev>
In-Reply-To: <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.patch.498c2d6827dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1916570336
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -100,20 +123,16 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace $out/bin/ras-mc-ctl \
> +      --replace-fail 'find_prog ("dmidecode")' '"${dmidecode}/bin/dmidecode"'
> +  '';
>  
>    passthru.tests = nixosTests.rasdaemon;
>  
> -  meta = with lib; {
> +  passthru.updateScript = gitUpdater { };

All other update scripts are pretty much deprecated because of how good `nix-update` is

```suggestion
  passthru.updateScript = nix-update-script { };
```
