From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Mon, 09 Dec 2024 16:39:11 +0000
Message-ID: <360835.rc1876312453@nixpkgs.nixlore.dev>
In-Reply-To: <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.patch.6e1b99d52d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1876312453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/huawei-solar/default.nix b/pkgs/development/python-modules/huawei-solar/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Python library for connecting to Huawei SUN2000 Inverters over Modbus";
> +    homepage = "https://gitlab.com/Emilv2/huawei-solar/";
> +    changelog = "https://gitlab.com/Emilv2/huawei-solar/-/tags/${version}";
> +    maintainers = with maintainers; [ Toomoch ];
> +    license = licenses.agpl3Only;
> +    broken = lib.versionAtLeast pymodbus.version "3.7.0";

```suggestion
```
We don't have any override for this and the build will fail because of https://gitlab.com/Emilv2/huawei-solar/-/blob/22e7caac1e5483507bea92a4447d79fd7d2708ad/pyproject.toml#L28 anyway
