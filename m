From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 18 May 2025 18:57:03 +0000
Message-ID: <287923.rc2094601346@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc2094539029@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc2094539029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2094601346
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1094,6 +1094,7 @@ in
>    public-inbox = handleTest ./public-inbox.nix { };
>    pufferpanel = handleTest ./pufferpanel.nix { };
>    pulseaudio = discoverTests (import ./pulseaudio.nix);
> +  qbittorrent = handleTest ./qbittorrent.nix { };

Good point. I wrote the test initially using a somewhat dated guide. Should be fixed now: https://github.com/fsnkty/nixpkgs/pull/3/commits/a04cfe28f732ad87cef7ce34ef6f6d486f5d64e8. 

Aside from removing the `handleTest` part it was also necessary to remove the `import ./make-test-python.nix ( )` part.

Checked that the tests are still running with `nix-build -A nixosTests.qbittorrent`
