From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.steam.extraCompatPackages not propagating STEAM_EXTRA_COMPAT_TOOLS_PATHS
Date: Tue, 26 Mar 2024 00:00:52 +0000
Message-ID: <298919.c2019129366@nixpkgs.nixlore.dev>
In-Reply-To: <298919@nixpkgs.nixlore.dev>
References: <298919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298919#issuecomment-2019129366
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed this solves the issue:

```shell
steam-run printenv | grep STEAM
ERROR: ld.so: object '/nix/store/brl34phbkm5j29lfnq5vagalx5pc89ns-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
STEAM_LD_LIBRARY_PATH=/lib64:/lib32:/steamrt/amd64/lib/x86_64-linux-gnu:/steamrt/amd64/lib:/steamrt/amd64/usr/lib/x86_64-linux-gnu:/steamrt/amd64/usr/lib:/steamrt/i386/lib/i386-linux-gnu:/steamrt/i386/lib:/steamrt/i386/usr/lib/i386-linux-gnu:/steamrt/i386/usr/lib:/run/opengl-driver/lib:/run/opengl-driver-32/lib
STEAM_FORCE_DESKTOPUI_SCALING=1.5
STEAM_EXTRA_COMPAT_TOOLS_PATHS=/nix/store/ra686qnhxflajwcy5a143rkn652kwa9m-proton-ge-bin-GE-Proton9-1-steamcompattool/
```

Thanks for the help!
