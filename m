From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamspeak6-client: Prevents Audio Playback for other Applications
Date: Tue, 11 Feb 2025 17:12:45 +0000
Message-ID: <380970.c2651498387@nixpkgs.nixlore.dev>
In-Reply-To: <380970@nixpkgs.nixlore.dev>
References: <380970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380970#issuecomment-2651498387
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It could be the difference with DEs, I'm using dwm on X11 that doesn't add any sound related config. Do you happen to be using KDE on wayland?

Yes, I use KDE Wayland.

> I can reproduce this too, can you check if [#381111](https://github.com/NixOS/nixpkgs/pull/381111) fixes your issue?

LGTM 👍

> True, you'd have to override the entire `installPhase` unfortunately. We could add a parameter like `extraLibraries` or something, but I prefer fixing issues like these in nixpkgs over people using a bunch of fix overlays in their configs that should be upstreamed.

I can't speak for others, but I used an overlay to [temporarily fix another bug](https://github.com/NixOS/nixpkgs/issues/338459). Then reported it and included the overlay in the issue to provide more information. I also like to avoid unnecessary overlays and currently don't have any myself.

Defining the list of libraries outside of the `installPhase` as `runtimeLibraries` (or preferably in accordance with conventions that I am not currently familiar with) would allow temporary overlays if necessary until the next package update. There may still be a small library missing for niche functions or Teamspeak 6 receives additional features that require further additions to the library list.

Someone could also simply force Alsa with a reduced list even though PulseAudio/PipeWire is installed in their system. Unfortunately, TS6 does not offer a simple choice for switching, so you simply overwrite the list without `libpulseaudio`.

For me, [PR #381111](https://github.com/NixOS/nixpkgs/pull/381111) makes it usable and I will keep it the way it is.

---

__P.S.:__ I still don't know why the VAD mode isn't saved to anything other than _Automatic_, but I suspect that this is more of a problem with TS6 itself and not with this Nix package.

![VAD Mode](https://github.com/user-attachments/assets/6e1feab8-1813-4bc6-91f6-dd1092eca8d0)

As expected, the logs no longer contain the lines related to Alsa.

```SH
$> TeamSpeak

Gtk-Message: 18:08:13.841: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libwindow-decorations-gtk-module.so: undefined symbol: gtk_module_display_init
[142661:142661:0211/180821.006064:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[142661:142661:0211/180821.134919:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
[142661:142661:0211/180829.889375:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
pool dtor
```
