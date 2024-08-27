From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tuxedo-drivers: init at 4.6.1
Date: Tue, 27 Aug 2024 16:52:03 +0000
Message-ID: <293017.c2313068445@nixpkgs.nixlore.dev>
In-Reply-To: <293017@nixpkgs.nixlore.dev>
References: <293017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293017#issuecomment-2313068445
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tried to package this today, only now I am seeing this thread...
> 
> I ended up with a working package using:
> 
> ```
> { lib, stdenv, fetchFromGitLab, linuxHeaders, pkgs, kernel, pahole }:
> 
> stdenv.mkDerivation (finalAttrs: {
>   pname = "tuxedo-drivers-${kernel.version}";
>   version = "4.6.2";
> 
>   src = fetchFromGitLab {
>     owner = "tuxedocomputers";
>     repo = "development/packages/tuxedo-drivers";
>     rev = "v${finalAttrs.version}";
>     hash = "sha256-HS/KGhgFW0vO2SSFYSdseQBhAZC70eAx9JvRgR6e6qs=";
>   };
> 
>   buildInputs = [
>     pahole
>     linuxHeaders
>   ];
> 
>   buildFlags = [ "all" ];
> 
>   makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> 
>   installPhase = ''
>     runHook preInstall
> 
>     mkdir -p "$out/lib/modules/${kernel.modDirVersion}"
> 
>     for module in clevo_acpi.ko clevo_wmi.ko \
>         ite_8291/ite_8291.ko ite_8291_lb/ite_8291_lb.ko \
>         ite_8297/ite_8297.ko ite_829x/ite_829x.ko \
>         tuxedo_compatibility_check/tuxedo_compatibility_check.ko \
>         tuxedo_io/tuxedo_io.ko \
>         tuxedo_keyboard.ko \
>         tuxedo_nb02_nvidia_power_ctrl/tuxedo_nb02_nvidia_power_ctrl.ko \
>         tuxedo_nb04/tuxedo_nb04_kbd_backlight.ko \
>         tuxedo_nb04/tuxedo_nb04_keyboard.ko \
>         tuxedo_nb04/tuxedo_nb04_power_profiles.ko \
>         tuxedo_nb04/tuxedo_nb04_sensors.ko \
>         tuxedo_nb04/tuxedo_nb04_wmi_ab.ko \
>         tuxedo_nb04/tuxedo_nb04_wmi_bs.ko \
>         tuxedo_nb05/tuxedo_nb05_ec.ko \
>         tuxedo_nb05/tuxedo_nb05_fan_control.ko \
>         tuxedo_nb05/tuxedo_nb05_kbd_backlight.ko \
>         tuxedo_nb05/tuxedo_nb05_keyboard.ko \
>         tuxedo_nb05/tuxedo_nb05_power_profiles.ko \
>         tuxedo_nb05/tuxedo_nb05_sensors.ko \
>         uniwill_wmi.ko; \
>       do
>         mv src/$module $out/lib/modules/${kernel.modDirVersion}
>     done
> 
>     runHook postInstall
>   '';
> 
> meta = with lib; {
>     description = "tuxedo-drivers kernel module";
>     homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
>     license = licenses.gpl3Plus;
>     maintainers = with maintainers; [ dasj19 ];
> };
> ```
> 
> Maybe we should merge our efforts and have this merged in the nixpkgs.
> I have a Tuxedo Book XA15 to test on.

Imo this way is way to complicated. My way works fine :)
