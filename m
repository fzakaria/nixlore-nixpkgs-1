From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Tue, 21 Jan 2025 23:39:25 +0000
Message-ID: <372135.c2605962907@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2605962907
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, interesting... I tried `__EGL_VENDOR_LIBRARY_FILENAMES=/run/opengl-driver/share/glvnd/egl_vendor.d/10_nvidia.json losslesscut --ozone-platform=wayland` and it doesn't give those errors and actually seems to work... perfectly?

```
2025-01-21T23:38:01.989Z info: Initializing config store
2025-01-21T23:38:02.001Z info: Waiting for app to become ready

(losslesscut:530836): Gtk-WARNING **: 23:38:02.043: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
2025-01-21T23:38:02.062Z info: CLI arguments {
  _: [],
  'disable-seccomp-filter-sandbox': true,
  disableSeccompFilterSandbox: true,
  'ozone-platform': 'wayland',
  ozonePlatform: 'wayland'
}
2025-01-21T23:38:02.175Z info: Current version 3.64.0
2025-01-21T23:38:02.175Z info: Newest version 3.64.0
```

losslesscut shows correctly under nvtop and nvidia-smi.


EDIT: you missed an _ in your env var. does that change anything or was that a mistake in the comment?
