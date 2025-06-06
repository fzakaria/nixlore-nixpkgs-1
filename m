From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Fri, 06 Jun 2025 15:09:44 +0000
Message-ID: <414472.r2905189600@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#pullrequestreview-2905189600
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original motivation behind the zenity dependency was not the general dialog handler but the `Wayland_ShowMessageBox` function. It is called when the library initialization failed for some reason and it always uses zenity, it can't use dbus since dbus may not be initialized. If the zenity fails to launch the user will just see nothing in such cases. That being said, I'm still in favor of removing it since the closure size reduction is significant.

As for the `libdecor`, after skimming the source I think we could build the gtk plugin in a separate derivation and then point `LIBDECOR_PLUGIN_DIR` to it in the `wrapGAppsHook`. That way gtk apps and sessions could still rely on it. The downside is that the plugin will be added as a dependency even to apps that don't use `libdecor` but I think it's preferable compared to every `libdecor` dependent having `gtk3` in its closure.
