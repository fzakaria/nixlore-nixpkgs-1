From: "thomX75" <thomX75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Double Commander (pkgs.doublecmd) will not mount drives when clicked on bar and will not display filetypes icons in folders
Date: Sat, 06 Jun 2026 12:28:41 +0000
Message-ID: <277556.c4638567920@nixpkgs.nixlore.dev>
In-Reply-To: <277556@nixpkgs.nixlore.dev>
References: <277556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277556#issuecomment-4638567920
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell, you created a double-issue here, one about drives mounting and one about icons display. It would be better if these 2 were seperate, but anyways.
> 
> About the 2nd, there seems to be a solution: [doublecmd/doublecmd#1681](https://github.com/doublecmd/doublecmd/issues/1681)

Thanks for that, I merged patch to my version of @tschan code. Don't use any plugins therefore lua, so that part is not present in it.

    (doublecmd.overrideAttrs (finalAttrs: previousAttrs: {
      # Enable disk mounting and unmounting support
      runtimeDependencies = [
        systemd
        udisks
      ];

      # Run autoPatchelf manually during postFixup
      dontAutoPatchelf = true;

      # Use system icon and MIME databases
      postPatch = (previousAttrs.postPatch or "") + ''
        substituteInPlace src/platform/unix/uunixicontheme.pas \
          --replace '/usr/share/icons' '/run/current-system/sw/share/icons'
        substituteInPlace src/platform/upixmapmanager.pas \
          --replace '/usr/share/mime/' '/run/current-system/sw/share/mime/'
      '';

      # Add UnRAR support and patch runtime libraries
      postFixup = ''
        autoPatchelf $out
        cp "${unrar}/lib/libunrar.so" "$out/lib/doublecmd/"
        wrapProgram "$out/bin/doublecmd"
      '';

      nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
        autoPatchelfHook
        makeWrapper
      ];
    }))
