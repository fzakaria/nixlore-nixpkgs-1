From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Fri, 12 Apr 2024 08:37:10 +0000
Message-ID: <303084.c2051294495@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2051294495
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand these correctly using `gapplication` is correct as it uses `DBusActivatable`.

I meant that `Exec` should not be used by the launcher. The launcher should use ask D-Bus daemon to start the app and ignore `Exec=`.

I would expect Plasma to support D-Bus activation since it is [mentioned in KDE docs](https://develop.kde.org/docs/features/d-bus/dbus_autostart_services/). Maybe it checks if program in `Exec` exists even if it would use D-Bus activation? Try copying the desktop file to `~/.local/share/application` and removing the `Exec` line to verify.

> However you mentioned that patching the absolute path to `gapplication` has its own issues.
> Is there any other option?

Having user install `glib` manually. But that would have to be communicated somehow.
