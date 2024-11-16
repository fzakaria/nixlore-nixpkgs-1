From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: init at 3.1.8
Date: Sat, 16 Nov 2024 20:48:51 +0000
Message-ID: <326699.rc1845236973@nixpkgs.nixlore.dev>
In-Reply-To: <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
References: <326699@nixpkgs.nixlore.dev> <326699.patch.f8db37f3a1bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326699#discussion_r1845236973
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sdl3.nix b/nixos/tests/sdl3.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +    testScript = ''
> +      machine.wait_for_x()
> +
> +      machine.execute("snake >&2 &")
> +
> +      machine.wait_for_window("examples/game/snake")
> +      machine.wait_for_text("examples/game/snake")

I think this is redundant since it reads the window title which is already checked by the line above.
