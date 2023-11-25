From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] tor-browser: 13.0.1 -> 13.0.5, mullvad-browser: 13.0.1 -> 13.0.4
Date: Sat, 25 Nov 2023 13:16:22 +0000
Message-ID: <269764.c1826305479@nixpkgs.nixlore.dev>
In-Reply-To: <269764@nixpkgs.nixlore.dev>
References: <269764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269764#issuecomment-1826305479
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a glxtest error on startup (on a GNOME + Wayland system):
```console
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.252773) [GFX1-]: glxt
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: glxtest: libEGL missing (t=0.252773) |[1][GFX1-]: 
```

This only happens on 23.11 & unstable, 23.05 still works.
Since this It'll just fallback to software rendering and doesn't break the general usability I'm still ok to merge this.
GPU acceleration was only recently added in #267085, and I'll create a new PR to fix this.
