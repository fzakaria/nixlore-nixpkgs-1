From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrock: init at 1.1.2
Date: Fri, 28 Mar 2025 22:52:42 +0000
Message-ID: <393275.rc2019528330@nixpkgs.nixlore.dev>
In-Reply-To: <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev> <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275#discussion_r2019528330
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrock/package.nix b/pkgs/by-name/xr/xrock/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp xrock $out/bin
> +
> +    runHook postInstall
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace-fail '/usr/local/bin/xrock' '${placehoulder "out"}/bin/xrock' \
      --replace-fail '/etc/udev/rules.d/99-xrock.rules' '${placeholder "out"}/etc/udev/rules.d/99-xrock.rules' \
      --replace-fail '/usr/share/licenses/xrock/LICENSE' '${placeholder "out"}/share/licenses/xrock/LICENSE'
  '';
```
This also takes care of the udev rules
