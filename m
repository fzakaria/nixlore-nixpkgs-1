From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LycheeSlicer: init at 7.3.1
Date: Sat, 28 Jun 2025 01:13:20 +0000
Message-ID: <378845.c3014794347@nixpkgs.nixlore.dev>
In-Reply-To: <378845@nixpkgs.nixlore.dev>
References: <378845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378845#issuecomment-3014794347
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tarinaky In order to fix the library issue, you need something like 
```nix
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
  '';

  extraLibraries = [
    xorg.libxshmfence
  ];

  meta = {
    description = "All-in-one 3D slicer for resin and FDM printers";
    homepage = "https://lychee.mango3d.io/";
    license = lib.licenses.unfree;
    # maintainers = with lib.maintainers; [ tarinaky ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "lychee";
  };
}
```
I tested on wayland and it still doesn't work. The library needs to be included in the runtime path, and the appimage wrapped. BuildInputs doesn't provide any runtime help. I copied the current config locally, added the above snippet and then it launched on wayland :)
