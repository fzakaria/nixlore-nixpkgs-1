From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sdl{2-compat,3}: clean up dependencies
Date: Mon, 23 Jun 2025 14:32:17 +0000
Message-ID: <414472.c2996736307@nixpkgs.nixlore.dev>
In-Reply-To: <414472@nixpkgs.nixlore.dev>
References: <414472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414472#issuecomment-2996736307
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the `libdecor`, after skimming the source I think we could build the gtk plugin in a separate derivation and then point `LIBDECOR_PLUGIN_DIR` to it in the `wrapGAppsHook`. That way gtk apps and sessions could still rely on it. The downside is that the plugin will be added as a dependency even to apps that don't use `libdecor` but I think it's preferable compared to every `libdecor` dependent having `gtk3` in its closure.

To follow up on this because I got distracted: this approach is unfortunately not viable because sdl3 apps built without using `wrapGAppsHook` would still need the access to plugins dir to display decorations in compositors without server side decorations. Ideally `LIBDECOR_PLUGIN_DIR` would be set by the user session and perhaps we could even add it somewhere for NixOS but that doesn't help with FHS distros.
