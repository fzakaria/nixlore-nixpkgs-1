From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:15:08 +0000
Message-ID: <390801.rc2850159100@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850159100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smfc/package.nix b/pkgs/by-name/sm/smfc/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/bin
> +    install src/smfc.py $out/bin/smfc
> +    cp ipmi/*.sh $out/bin
> +    substituteInPlace $out/bin/fan_measurement.sh --replace "./set_ipmi_fan_level.sh" "$out/bin/set_ipmi_fan_level.sh"
> +    for fn in `ls  $out/bin/*.sh`; do
> +      substituteInPlace $fn --replace "ipmitool" "${ipmitool}/bin/ipmitool"
> +    done
> +    substituteInPlace $out/bin/smfc --replace "/usr/sbin/smartctl" "${smartmontools}/bin/smartctl" --replace "/usr/sbin/hddtemp" "${hddtemp}/bin/hddtemp" --replace "/usr/bin/ipmitool" "${ipmitool}/bin/ipmitool"

```suggestion
      substituteInPlace $fn \
        --replace-fail "ipmitool" "${ipmitool}/bin/ipmitool"
    done
    substituteInPlace $out/bin/smfc \
      --replace-fail "/usr/sbin/smartctl" "${lib.getExe smartmontools}" \
      --replace-fail "/usr/sbin/hddtemp" "${lib.getExe hddtemp}" \
      --replace-fail "/usr/bin/ipmitool" "${lib.getExe ipmitool}"
```
