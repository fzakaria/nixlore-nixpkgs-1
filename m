From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thorium-browser: init at 120.0.6099.235
Date: Wed, 07 Feb 2024 13:18:52 +0000
Message-ID: <284085.c1932034747@nixpkgs.nixlore.dev>
In-Reply-To: <284085@nixpkgs.nixlore.dev>
References: <284085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284085#issuecomment-1932034747
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ya let's try that ^^ @networkException @emilylange

Hi :)

> @rgri btw it could be of interest to also incorporate thorium [at `programs.chromium` like the others there](https://github.com/NixOS/nixpkgs/blob/592047fc9e4f7b74a4dc85d1b9f5243dfe4899e3/nixos/modules/programs/chromium.nix#L105-L113)

The `nixos/chromium` module has no ownership and we (@networkException and I) don't know much about it.
We only really maintain the chromium package itself (`pkgs.chromium` and `pkgs.ungoogled-chromium`) and `nixos/tests/chromium` (which is in dire need of a total rewrite and has been in my backlog for some months).

So I am afraid you are on your own with `nixos/chromium` :(

> @KiaraGrouwstra thank you for the suggestion. I also see that there is a generalized test suite for some of the chromium packages, which might be good to hook into.

Feel free to hook into the test suite. But I would recommend deferring it to another PR, so the scope of this PR stays small (easier to review).
I cannot guarantee that `throrium-browser` will work with `nixos/tests/chromium` forever, but given it's just yet another chromium fork, it should be fine :)

> Edit: To be clear, I'm trying to find somewhat complete best practices for a chromium-based browser in nixpkgs.

Not sure what to tell you. This is a `-bin` package and `pkgs.chromium` is built from source. Again, I am afraid I can't help you with that, simply due to the lack of knowledge. Sorry.

This is closer to the chromium darwin efforts (also `-bin`) from #244152. Maybe someone from there can help^^
