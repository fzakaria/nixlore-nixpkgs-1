From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.{sf, terra, vapour}: fix builds on darwin
Date: Fri, 11 Oct 2024 12:17:20 +0000
Message-ID: <344498.c2407292524@nixpkgs.nixlore.dev>
In-Reply-To: <344498@nixpkgs.nixlore.dev>
References: <344498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344498#issuecomment-2407292524
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some testing on a Darwin system it seems there's no issue with `pkg-config`:
```
; nix-shell -p proj pkg-config --command 'pkg-config proj --libs'
-L/nix/store/jbaggmcq0gl5ax8h9j66vz46c4kz586g-proj-9.4.1/lib -lproj
; nix-shell -p proj pkg-config --command 'pkg-config proj --cflags'
-I/nix/store/86xp4sgwkx9gnr00q88hz0z5bv3j2900-proj-9.4.1-dev/include
```
Digging into the terra configure script revealed this:
https://github.com/rspatial/terra/blob/4e62696b86a1cc96c65adb04008c9fc819e1bab2/configure.ac#L398C1-L399C53
which explains the behaviour (as it adds `--static`).

I need to check the other packages but if it's a similar case then I'm happy with this PR as is.
