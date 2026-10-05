From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus broker errors "ignoring duplicate name"
Date: Mon, 05 Oct 2026 14:22:59 +0000
Message-ID: <303078.c5996426817@nixpkgs.nixlore.dev>
In-Reply-To: <303078@nixpkgs.nixlore.dev>
References: <303078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-5996426817
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since D-Bus is a fairly fundamental library, rebuilding it could potentially trigger rebuilds of quite a few dependent packages as well.

(You're right about libdbus being widely used, but dependent packages get that via `pkgs.dbus`, which we don't need to touch: the approach from https://github.com/NixOS/nixpkgs/issues/303078#issuecomment-4698342707 only has to rebuild NixOS's `services.dbus.brokerPackage`, which doesn't cause slow rebuilds. And in the other direction, dbus-broker's dependency tree isn't that large, so rebuilds aren't all that frequent either.

But yeah, at this point there's no perfect solution: my patch filters out just the actually harmless cases (but has to patch dbus-broker), #549241 needs changes to other NixOS modules to not break functionality and can't fix NixOS / home-manager collisions, while filtering the log message entirely can (in theory, it's not _that_ likely a problem) silence the warning even if it involves two conflicting config files for the same name that are actually different.)
