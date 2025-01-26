From: "bpresles" <bpresles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.11] Backport Linux 6.13 module fixes, set `latest` back to 6.13
Date: Sun, 26 Jan 2025 20:13:57 +0000
Message-ID: <376651.c2614574867@nixpkgs.nixlore.dev>
In-Reply-To: <376651@nixpkgs.nixlore.dev>
References: <376651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376651#issuecomment-2614574867
X-GitHub-Login: bpresles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this issue, the out of tree modules build fixes should have been integrated to 24.11, but when I run `sudo nixos-rebuild switch` event with "--upgrade-all" option, I still get :

```
       > /nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:777: /nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/include/config/auto.conf: No such file or directory
       > make: *** [/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/source/Makefile:251: __sub-make] Error 2
       > make: Leaving directory '/nix/store/yams2a5wc4qg2i815affb5yh1pbwgf3k-linux-6.13-dev/lib/modules/6.13.0/build'
       For full logs, run 'nix log /nix/store/v69ysbxxdd68hszmjq4ydiqnap672hym-applesmc-next-0.1.5-6.13.drv'.
```

Also content of my out of tree kernel module config:

```
{ lib, stdenv, fetchFromGitHub, kernel }:
let
  version = "0.1.5";
  sha256 = "Kh34suuoCLSBZH64EzqgIMJHjRVowmL94MEhHgx4GNg=";
in
stdenv.mkDerivation {
  name = "applesmc-next-${version}-${kernel.version}";

  passthru.moduleName = "applesmc-next";

  src = fetchFromGitHub {
    owner = "c---";
    repo = "applesmc-next";
    rev = version;
    inherit sha256;
  };

  nativeBuildInputs = kernel.moduleBuildDependencies;

  setSourceRoot = ''
    export sourceRoot=$(pwd)/source
  '';

  makeFlags = kernel.makeFlags ++ [
    "-C"
    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "M=$(sourceRoot)"
  ];

  buildFlags = [ "modules" ];
  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
  installTargets = [ "modules_install" ];

  meta = with lib; {
    description = "Patches to the Linux kernel that allow setting battery charge thresholds on Intel Apple devices.";
    homepage = "https://github.com/c---/applesmc-next";
    license = licenses.gpl2Plus;
    maintainers = [ maintainers.c-- ];
    platforms = platforms.linux;
  };
}
```

And lines on my `configuration.nix` to include it:

```
  # Modules
  boot.kernelModules = [ "applesmc-next" ];
  boot.extraModulePackages = with config.boot.kernelPackages; [ 
  	(callPackage ./extra/applesmc-next.nix {}) 
  ];
```

Is there anything to do to get the fixes?
