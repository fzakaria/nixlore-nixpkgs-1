From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh runs on top of Steam
Date: Tue, 02 Jan 2024 06:26:59 +0000
Message-ID: <278204.c1873657876@nixpkgs.nixlore.dev>
In-Reply-To: <278204@nixpkgs.nixlore.dev>
References: <278204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278204#issuecomment-1873657876
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just removed Phosh from the flake.  Now I'm stuck in a sessionless purgatory because Phosh didn't clean up its Wayland session upon exit (similar to https://github.com/hyprwm/Hyprland/issues/4226).

```
systemctl --user show-environment
```
shows that `WAYLAND_DISPLAY` is set to `wayland-0` (when it should be unset during session exit).
