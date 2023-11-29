From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bottles: Can't switch from "Library" to "Bottles" tab because `ca.desrt.dconf` dbus service is missing
Date: Wed, 29 Nov 2023 04:39:59 +0000
Message-ID: <270565.c1831205590@nixpkgs.nixlore.dev>
In-Reply-To: <270565@nixpkgs.nixlore.dev>
References: <270565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270565#issuecomment-1831205590
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I 100% agree that there needs to be a way to communicate extra information from the package maintainer to the end user. However I don't think this can be done programmatically as you have to also cater for non-NixOS usage of nix packages. In this case on non-NixOS there is no option to be set, rather the user has to make sure that dconf is installed on their host OS. Also it's not always easy to check programmatically whether an option exists / is set etc.

I'm not convinced writing run-time dependency checks is that hard, perhaps I'm underthinking it... My feeling is writing the wrappers that make Nix packages run with everything in /nix/store is quite a bit harder, it's more a problem of not knowing what checks are required until someone hits a problem with a dependency being missing.

> The only universal solution I can think of is an Arch style wiki, where each nix package gets it's own entry which contains extra information about the settings / other packages needed etc. in order for the package to work as intended. What do you think?

Additional notes on the nix-package search page would potentially be helpful, but it still requires the user to go hunt it down.   

Better would be to modify the wrapper when their's a known dependency such as in this case (or as I discovered earlier this year KDE Partition Manager requiring `programs.partition-manager.enable = true;` in [order to open](https://github.com/NixOS/nixpkgs/issues/196280)) to open a popup that get's the user's attention advising them of a runtime problem.  This can potentially bring the solution to the user rather then asking them go hunt..  That could even be your wiki idea if it's a complex issue.

Bottles wrapper is written in python, but if we were to pretend it was a shell script for a second... 

1. Incorporate a utility like [script-dialog](https://github.com/deftdawg/script-dialog) into the OS (I didn't write it, just patched it for bash location)
2. When a wrapper is invoked to start the program, check something like this and notify the user of an issue and fix:

```sh
#!/usr/bin/env bash
source "/usr/bin/script-dialog.sh"

# Check the runtime requirement
dbus-send --session --dest=ca.desrt.dconf --type=method_call --print-reply /ca/desrt/dconf org.freedesktop.DBus.Introspectable.Introspect >/dev/null || (
  relaunchIfNotVisible
  # Failed, now pop-up a dialog telling the user what the issue is so they can go fix it
  APP_NAME="Bottles wrapper"
  WINDOW_ICON=$(standardIconError)
  # NixOS vs Nix messaging 
  [ -f /etc/NIXOS ] \ 
    && messagebox "Error: 'ca.desrt.dconf' dbus service is missing - On NixOS 'programs.dconf.enable = true;' must be applied to your configuration.nix" \
    || messagebox "Error: 'ca.desrt.dconf' dbus service is missing - please insure dbus service 'ca.desrt.dconf' is installed and running then try again."
  fi
  # exit?
)
...
# do wrapper stuff
# run bottles binary
```
