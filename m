From: "Rafostar" <Rafostar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Sat, 27 Apr 2024 13:37:22 +0000
Message-ID: <306548.c2080680392@nixpkgs.nixlore.dev>
In-Reply-To: <306548@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2080680392
X-GitHub-Login: Rafostar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa
```sh
0:00:00.511464359 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1005:_video_sink_changed_cb:<ClapperGtkVideo@0x2347660> Video sink changed to: (NULL)
0:00:00.511491901 679006      0x25956b0 DEBUG        clappergtkvideo clapper-gtk-video.c:1038:_video_sink_changed_cb:<ClapperGtkVideo@0x2347660> No widget from video sink, using placeholder
```
> Seems to be a problem with hyprland, we have nothing to do with it

From the log it seems to be a packaging problem, actually.

Normally at startup Clapper requests GStreamer to load and create a videosink (in case of GStreamer 1.24 - `glsinkbin` together with `clappersink`), but here it seems to be not found, `NULL` is returned and then Clapper tires to recover by using any other video display it can find and ends up with one that cannot be placed within UI - thus another window is created to display video.
