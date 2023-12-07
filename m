From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-ide: Init at 2.2.1
Date: Thu, 07 Dec 2023 15:36:24 +0000
Message-ID: <272554.rc1419157625@nixpkgs.nixlore.dev>
In-Reply-To: <272554.rc1418184565@nixpkgs.nixlore.dev>
References: <272554@nixpkgs.nixlore.dev> <272554.rc1418184565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272554#discussion_r1419157625
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
> +    install -Dm444 ${appimageContents}/${pname}.png -t $out/share/pixmaps/
> +  '';
> +
> +  extraPkgs = pkgs: with pkgs; [ libsecret ];
> +
> +  meta = with lib; {
> +    description = "Open-source electronics prototyping platform";

This is already covered by `appimageTools`

```bash
$ nix eval .#arduino-ide.meta.sourceProvenance
[ { isSource = false; shortName = "binaryNativeCode"; } ]
```
