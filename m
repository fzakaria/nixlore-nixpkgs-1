From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ryzen_smu: init at 0.1.5, ryzen_monitor_ng: init at 2.0.5
Date: Thu, 28 Dec 2023 02:06:39 +0000
Message-ID: <271342.rc1437329174@nixpkgs.nixlore.dev>
In-Reply-To: <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
References: <271342@nixpkgs.nixlore.dev> <271342.patch.cc0f05649269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271342#discussion_r1437329174
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ryzen-smu/default.nix b/pkgs/os-specific/linux/ryzen-smu/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  meta = with lib; {
> +    #broken = stdenv.isAarch64;
> +    description = "A Linux kernel driver that exposes access to the SMU (System Management Unit) for certain AMD Ryzen Processors";
> +    homepage = "https://gitlab.com/leogx9r/ryzen_smu";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ Cryolitia phdyellow ];
> +    platforms = platforms.linux;
> +    mainProgram = "monitor_cpu";

```suggestion
    description = "A Linux kernel driver that exposes access to the SMU (System Management Unit) for certain AMD Ryzen Processors";
    homepage = "https://gitlab.com/leogx9r/ryzen_smu";
    license = licenses.gpl2Plus;
    maintainers = with maintainers; [ Cryolitia phdyellow ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "monitor_cpu";
```

> The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy. If a program ought to work on a certain platform, but doesn’t, the platform should be included in meta.platforms, but marked as broken with e.g. meta.broken = !hostPlatform.isWindows. Of course, this begs the question of what “ought” means exactly. That is left to the package maintainer.

see https://nixos.org/manual/nixpkgs/stable/#sec-allow-unsupported-system
