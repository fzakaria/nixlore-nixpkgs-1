From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: fix dependencies
Date: Sat, 22 Mar 2025 13:48:53 +0000
Message-ID: <392101.c2745275622@nixpkgs.nixlore.dev>
In-Reply-To: <392101@nixpkgs.nixlore.dev>
References: <392101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392101#issuecomment-2745275622
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld `nix-check-deps` output is now:
```
/nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/64gkszpswcwhqmdw766kxza7s7fizbqb-wayland-protocols-1.41.drv
/nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/19kdaydrmspb678fxsn5sgqyq9kzgzix-libspatialaudio-0.3.0.drv
/nix/store/19hrd7viybdfdz2q7q9gq2alxwwxf46k-vlc-3.0.21.drv has unused dependency: /nix/store/3dcdjmlq4cpfw8dd3jw8mz6qiym2dkz4-live555-2024.09.20.drv
```
These all seem to be false positives (libspatialaudio and live555 are statically linked, and wayland-protocols kinda too in that protocol code is generated from its XML files).
