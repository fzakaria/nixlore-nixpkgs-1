From: "ddanon" <ddanon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable deprecation
Date: Tue, 16 Jul 2024 22:12:21 +0000
Message-ID: <323711.c2231908354@nixpkgs.nixlore.dev>
In-Reply-To: <323711@nixpkgs.nixlore.dev>
References: <323711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323711#issuecomment-2231908354
X-GitHub-Login: ddanon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar -- thanks for your response addressing the issue. I appreciate your help!

> This is either issue with your config, in which case you should just replace the `nixUnstable` attribute, or with one of your flake inputs, in which case you should get them to fix it/update them. Either way, it is not a Nixpkgs bug.

The reason I added this with the 'needs documentation' tag is that I never manually set `nix.package` anywhere in my config. Therefore it was unclear to me why this deprecation to an option that I didn't set would break my config. Until the next half of your response:

> Try checking if you have `nixUnstable` anywhere in your flake or sources of your flake input. Also please run the command with `--show-trace` as suggested by the error message for more info.

This makes way more sense! I didn't think about the possibility of the issue being in a flake input source, but that could explain the behavior I was seeing.
