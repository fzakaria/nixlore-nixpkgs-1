From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cinnamon: gpaste-reloaded applet not working
Date: Fri, 22 Dec 2023 13:53:58 +0000
Message-ID: <276028.c1867714655@nixpkgs.nixlore.dev>
In-Reply-To: <276028@nixpkgs.nixlore.dev>
References: <276028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276028#issuecomment-1867714655
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does sessionPath actually work right now?

Changing the mentioned line to:

```
      services.xserver.displayManager.sessionCommands = ''
        if test "$XDG_CURRENT_DESKTOP" = "X-Cinnamon"; then
            echo "Yesssssssssssssssssss!!!!!!!!!!!!!!"
            true
            ${concatMapStrings (p: ''
              if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
                export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
              fi

              if [ -d "${p}/lib/girepository-1.0" ]; then
                export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
                export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
              fi
            '') cfg.sessionPath}
        else
            echo "Nooooo!!!!!!!!, value is $XDG_CURRENT_DESKTOP"
        fi
      '';
```

Then build nixosTests.cinnamon, I got 

![](https://github.com/NixOS/nixpkgs/assets/20080233/2c94a4f0-2178-4fb9-b4bb-15739c6b0acc)

So looks like XDG_CURRENT_DESKTOP is even not set when we run those lines.
