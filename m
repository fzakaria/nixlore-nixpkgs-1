From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:14:17 +0000
Message-ID: <390801.rc2850156923@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850156923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smfc/package.nix b/pkgs/by-name/sm/smfc/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install src/smfc.py $out/bin/smfc
> +    cp ipmi/*.sh $out/bin
> +    substituteInPlace $out/bin/fan_measurement.sh --replace "./set_ipmi_fan_level.sh" "$out/bin/set_ipmi_fan_level.sh"

```suggestion
    substituteInPlace $out/bin/fan_measurement.sh \
      --replace-fail "./set_ipmi_fan_level.sh" "$out/bin/set_ipmi_fan_level.sh"
```
