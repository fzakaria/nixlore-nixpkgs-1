From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-network-manager: init at 2024-09-03
Date: Fri, 28 Feb 2025 18:22:07 +0000
Message-ID: <379331.rc1975848239@nixpkgs.nixlore.dev>
In-Reply-To: <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
References: <379331@nixpkgs.nixlore.dev> <379331.patch.3e929a828365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379331#discussion_r1975848239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-network-manager/package.nix b/pkgs/by-name/ro/rofi-network-manager/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    install -Dm 0755 network-manager.sh $out/bin/rofi-network-manager
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/bin/rofi-network-manager \
> +      --replace-fail "sudo " "/run/wrappers/bin/sudo "

If we keep using sudo from PATH then it might work on none nixos systems
