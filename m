From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: add ozone platform hint for wayland
Date: Wed, 16 Oct 2024 19:57:05 +0000
Message-ID: <335867.c2417825554@nixpkgs.nixlore.dev>
In-Reply-To: <335867@nixpkgs.nixlore.dev>
References: <335867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335867#issuecomment-2417825554
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a Hyprland problem then, running on XWayland somehow is buggy and does not work sometimes.
> 
> Same thing happened with [#346189 (comment)](https://github.com/NixOS/nixpkgs/pull/346189#issuecomment-2391797898). So CC @fufexan, could you take a look?
> 
> ```
> ❯  hyprctl version -j
> {
>     "branch": "",
>     "commit": "6ae89940c761d4ed4317df0af29e8df41d472091",
>     "dirty": false,
>     "commit_message": "",
>     "commit_date": "2024-10-09",
>     "tag": "",
>     "commits": "5323",
>     "buildAquamarine": "0.4.2",
>     "flags": []
> }
> ```

Just checked, seems to work for me.

As for the linked issue, I couldn't get it to work
```
› DISPLAY=:0 NIXOS_OZONE_WL= WAYLAND_DISPLAY= wire-desktop 
[613079:1016/225518.938028:ERROR:wayland_connection.cc(196)] Failed to connect to Wayland display: Connection refused (111)
[613079:1016/225518.938077:ERROR:ozone_platform_wayland.cc(264)] Failed to initialize Wayland platform
[613079:1016/225518.938083:ERROR:env.cc(257)] The platform failed to initialize.  Exiting.
zsh: segmentation fault (core dumped)  WAYLAND_DISPLAY= wire-desktop
```
