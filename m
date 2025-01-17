From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Fri, 17 Jan 2025 11:46:51 +0000
Message-ID: <373539.c2598189164@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2598189164
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ WAYLAND_DEBUG=1 jellyfinmediaplayer |& grep set_app_id
> (no output)
> ```

But forcing wayland, it the app id gets set:

```
$ WAYLAND_DEBUG=1 QT_QPA_PLATFORM=wayland ./result/bin/jellyfinmediaplayer |& grep app_id
[1569261.892] {Default Queue}  -> xdg_toplevel#25.set_app_id("com.github.iwalton3.jellyfin-media-player")
```

(When run like this the icon is correct in the dash/dock.)
