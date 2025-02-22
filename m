From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains-toolbox: 2.5.1.34629 -> 2.5.3.37797
Date: Sat, 22 Feb 2025 07:17:08 +0000
Message-ID: <384149.rc1966462387@nixpkgs.nixlore.dev>
In-Reply-To: <384149.patch.b7f83285a846@nixpkgs.nixlore.dev>
References: <384149@nixpkgs.nixlore.dev> <384149.patch.b7f83285a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384149#discussion_r1966462387
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
> @@ -63,15 +74,15 @@ stdenv.mkDerivation {
>    passthru.updateScript = genericUpdater {
>      versionLister = writeShellScript "jetbrains-toolbox-versionLister" ''
>        curl -Ls 'https://data.services.jetbrains.com/products?code=TBA&release.type=release' \
> -        | jq -r '.[] | .releases | flatten[] | .build'
> +        | ${jq}/bin/jq -r '.[] | .releases | flatten[] | .build'

```suggestion
        | ${lib.getExe jq} -r '.[] | .releases | flatten[] | .build'
```
