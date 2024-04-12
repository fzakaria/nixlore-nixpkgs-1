From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cpupower-gui launches through CLI but fails to launch through .desktop file
Date: Fri, 12 Apr 2024 09:28:27 +0000
Message-ID: <303084.c2051390239@nixpkgs.nixlore.dev>
In-Reply-To: <303084@nixpkgs.nixlore.dev>
References: <303084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303084#issuecomment-2051390239
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant that `Exec` should not be used by the launcher. The launcher should use ask D-Bus daemon to start the app and ignore `Exec=`.

This sounds like something that would need to be fixed in the launcher, not here.
As I understood the docs above, the `.desktop` file is correct and having `gapplication` as the command will make sure that the dbus activation takes place even when the launcher uses the command from `Exec`. `gapplication` is a fallback compatibility layer.

> Having user install `glib` manually. But that would have to be communicated somehow.

`glib` is [already in `buildInputs`](https://github.com/NixOS/nixpkgs/blob/04326b244c47b983282d61645c2822cf0e352931/pkgs/os-specific/linux/cpupower-gui/default.nix#L68). If we patch the `.desktop` file to refer to this dependency, won't this be automatically handled? It won't be in `PATH` but the dependency will be on the system so referring to it with full path should be fine. I thought this is how it is handled in other cases where we want to avoid searching `PATH`.

Or am I missing something here?
