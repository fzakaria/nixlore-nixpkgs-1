From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix dependencies
Date: Sat, 22 Mar 2025 15:02:05 +0000
Message-ID: <392101.c2745310693@nixpkgs.nixlore.dev>
In-Reply-To: <392101@nixpkgs.nixlore.dev>
References: <392101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392101#issuecomment-2745310693
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LordGrimmauld `nix-check-deps` output is now:
> 
> ```
> /nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/64gkszpswcwhqmdw766kxza7s7fizbqb-wayland-protocols-1.41.drv
> /nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/19kdaydrmspb678fxsn5sgqyq9kzgzix-libspatialaudio-0.3.0.drv
> /nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/3dcdjmlq4cpfw8dd3jw8mz6qiym2dkz4-live555-2024.09.20.drv
> ```
> 
> These all seem to be false positives (libspatialaudio and live555 are statically linked, and wayland-protocols kinda too in that protocol code is generated from its XML files).

False positives are currently somewhat expected, i don't yet have found a good way to detect static linking and test inputs from the .drv alone. I might however add these to the "allowed unused dependencies" list so they don't get flagged anymore.

As to changes: I see you added libmpeg2. Is this intended, and is this a good idea? libmpeg2 is unmaintained upstream for over a decade at this point, adding it as new dependency feels wrong.
