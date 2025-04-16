From: "jiriks74" <jiriks74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trakkr: init at 0.1.7
Date: Wed, 16 Apr 2025 11:14:30 +0000
Message-ID: <386708.c2809253389@nixpkgs.nixlore.dev>
In-Reply-To: <386708@nixpkgs.nixlore.dev>
References: <386708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386708#issuecomment-2809253389
X-GitHub-Login: jiriks74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a draft of the script. I think its functionality is good enough but I'd like some feedback on the error/info messages.

Script
```bash
    #!/usr/bin/env bash
    if [[ -n "\$TRAKKR_CUSTOM_JOURNAL_LOCATION" ]] && [[ ! -d "\$TRAKKR_CUSTOM_JOURNAL_LOCATION" ]]; then
      zenity --error --text="'TRAKKR_CUSTOM_JOURNAL_LOCATION' is set but leads to a non-existent directory!"
      zenity --info --text="You have to be in game at least once to generate the journal files."
      exit 1
    fi

    if [[ -z "\$TRAKKR_CUSTOM_JOURNAL_LOCATION" ]] && [[ ! -d "\$HOME/Saved Games/Frontier Developments/Elite Dangerous" ]]; then
      if [[ -d "\$HOME/.local/share/Steam/steamapps/compatdata/359320/pfx/drive_c/users/steamuser/Saved Games/" ]]; then
        TRAKKR_CUSTOM_JOURNAL_LOCATION="$${HOME}/.local/share/Steam/steamapps/compatdata/359320/pfx/drive_c/users/steamuser/Saved Games/"
      else
        zenity --error --text="Could not determine the location of journal files!"
        zenity --info --text="Set the 'TRAKKR_CUSTOM_JOURNAL_LOCATION' environment variable to the correct directory."
        exit 1
      fi
    fi

    # Code relies on checking app.isPackaged, which returns false if the executable is electron.
    # Set ELECTRON_FORCE_IS_PACKAGED=1.
    # https://github.com/electron/electron/issues/35153#issuecomment-1202718531
    export ELECTRON_FORCE_IS_PACKAGED=1

    '${electron_33}/bin/electron' $out/share/lib/Trakkr/resources/app.asar \
      \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} \
      --disable-gpu \
      --disable-gpu-rendering \
      $@
```
