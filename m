From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Mon, 05 May 2025 07:55:25 +0000
Message-ID: <395656.rc2073000490@nixpkgs.nixlore.dev>
In-Reply-To: <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.patch.5ea028a8f6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2073000490
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    substituteInPlace $out/bin/better-control \
> +      --replace-fail "/bin/bash" "/usr/bin/env bash" \
> +      --replace-fail "python3 " ""
> +    substituteInPlace $out/bin/control \
> +      --replace-fail "/bin/bash" "/usr/bin/env bash" \
> +      --replace-fail "python3 " ""
> +    substituteInPlace $out/share/applications/better-control.desktop \
> +      --replace-fail "/usr/bin/" ""

Use `patchShebangs` instead of these manual substitutions.
