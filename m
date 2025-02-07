From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:06:44 +0000
Message-ID: <379118.rc1946498950@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a02b183b85d7@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a02b183b85d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946498950
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    echo 'SUBSYSTEM=="misc", KERNEL=="pn544", MODE="0666", GROUP="dialout"' > $out/etc/udev/rules.d/99-nxp-pn5xx.rules
> +  '';
> +
> +  meta = with lib; {
> +    description = "NXP's NFC Open Source Kernel mode driver with ACPI configuration support";
> +    homepage = "https://github.com/jr64/nxp-pn5xx";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ stargate01 ];

```suggestion
    maintainers = with lib.maintainers; [ stargate01 ];
```
