From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 23:06:15 +0000
Message-ID: <263242.rc1372404576@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1372388735@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1372388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1372404576
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    mutagen
> +    ordered-set
> +    pycryptodomex
> +    pygobject3
> +    requests
> +    websockets
> +    ytmusicapi
> +    mpris_server

gst-python isn't needed as access to gstreamer comes via gi interface (pygobject3). the rest are dependencies for imported modules, and I think as long as they are listed in the propagatedBuildInputs they will be included by this module.

`ordered-set` is just needed by the nuitka build, so that can be moved to `natvieBuildInputs` and `pygobject3` should be added back, even though it comes in from mpris_server, it is a direct import of monophony so should be included.
