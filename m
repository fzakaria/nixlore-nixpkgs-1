From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffelstudio: init at 25.02.98732
Date: Sat, 05 Jul 2025 05:00:36 +0000
Message-ID: <422556.rc2186673002@nixpkgs.nixlore.dev>
In-Reply-To: <422556.rc2186499921@nixpkgs.nixlore.dev>
References: <422556@nixpkgs.nixlore.dev> <422556.rc2186499921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422556#discussion_r2186673002
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffelstudio/package.nix b/pkgs/by-name/ei/eiffelstudio/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    [
> +      adwaita-icon-theme
> +      cairo
> +      gdk-pixbuf
> +      glib
> +      gtk3
> +      pango
> +      pkg-config

That makes sense, so I've removed it. However, I do have one small question. This application also makes use of a compiler, and maybe pkg-config, gtk3 at runtime. It depends on whether you're building a console or graphical application. Basically it's the main purpose of this software. How would you recommend I run it then, through my own shell or flake that brings in these dependencies around the app?

Or should I be using wrapGAppsHook or similar? Sorry, I am completely new to the codebase. I tried to look at other IDEs to see how this might be handled, but I'm not sure.

In general, the application expects headers and libraries from GTK/X11 to be available, and it relies on pkg-config to find them IIRC.
