From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Wed, 27 Dec 2023 14:54:14 +0000
Message-ID: <271342.rc1437090170@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437090170
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    install ryzen_smu.ko -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/ryzen_smu
> +    install ${monitor-cpu}/bin/monitor_cpu -Dm755 -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    broken = stdenv.isAarch64;

Have you tested it to building (just building) on aarch64?
