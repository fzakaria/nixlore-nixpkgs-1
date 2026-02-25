From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add supermicro fan control
Date: Wed, 25 Feb 2026 00:15:20 +0000
Message-ID: <390801.rc2850159558@nixpkgs.nixlore.dev>
In-Reply-To: <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
References: <390801@nixpkgs.nixlore.dev> <390801.patch.79e23a7c3722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390801#discussion_r2850159558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smfc/package.nix b/pkgs/by-name/sm/smfc/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    substituteInPlace $out/bin/smfc --replace "/usr/sbin/smartctl" "${smartmontools}/bin/smartctl" --replace "/usr/sbin/hddtemp" "${hddtemp}/bin/hddtemp" --replace "/usr/bin/ipmitool" "${ipmitool}/bin/ipmitool"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Super Micro Fan Control";
> +    homepage = "https://github.com/petersulyok/smfc/tree/main";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ poelzi ];

```suggestion
  meta = {
    description = "Super Micro Fan Control";
    homepage = "https://github.com/petersulyok/smfc/tree/main";
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ poelzi ];
```
