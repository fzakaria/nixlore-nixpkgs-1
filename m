From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpi-agent: init at 1.11
Date: Thu, 12 Dec 2024 11:04:07 +0000
Message-ID: <361746.rc1881857510@nixpkgs.nixlore.dev>
In-Reply-To: <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
References: <361746@nixpkgs.nixlore.dev> <361746.patch.0cf1b130260d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361746#discussion_r1881857510
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glpi-agent/package.nix b/pkgs/by-name/gl/glpi-agent/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs bin
> +
> +    substituteInPlace "lib/GLPI/Agent/Tools/Linux.pm" \
> +      --replace /sbin/ip ${iproute2}/sbin/ip
> +    substituteInPlace "lib/GLPI/Agent/Task/Inventory/Linux/Networks.pm" \
> +      --replace /sbin/ip ${iproute2}/sbin/ip

```suggestion
      --replace-fail /sbin/ip ${iproute2}/sbin/ip
```
