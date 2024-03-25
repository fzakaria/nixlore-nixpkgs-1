From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: init at 0.129.1
Date: Mon, 25 Mar 2024 09:42:55 +0000
Message-ID: <284010.c2017593761@nixpkgs.nixlore.dev>
In-Reply-To: <284010@nixpkgs.nixlore.dev>
References: <284010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284010#issuecomment-2017593761
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO the binary path should not be hard coded in the Exec entry as it will break any override

Wouldn't an override cause `$out` to get a different value anyway? So it would still generate the desktop entry with the right path.

I added the full path because associating the desktop entry with any arbitrary executable in your PATH seems like a bad idea (easy to subvert accidentally or maliciously without access to root or nix-users) given how much importance Wayland gives the desktop entries. But looking at other packages, even big ones like firefox seem to just go with the plain executable name. Idk if NixOS has a convention for this one way or another. Either way, that is easy to drop - just remove the path from `makeDesktopEntry` and the call to `substituteAllInPlace` from the line after it.
