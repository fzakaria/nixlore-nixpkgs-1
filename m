From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:06:32 +0000
Message-ID: <379118.rc1946498703@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.a02b183b85d7@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.a02b183b85d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946498703
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/etc/udev/rules.d
> +    echo 'SUBSYSTEM=="misc", KERNEL=="pn544", MODE="0666", GROUP="dialout"' > $out/etc/udev/rules.d/99-nxp-pn5xx.rules
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
