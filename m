From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Wed, 06 Dec 2023 06:18:43 +0000
Message-ID: <269790.c1842164160@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1842164160
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting! If I run Spotify from the command line, the window works fine (except font rendering is borked, and text looks fuzzy), although I do get some logs:

```
❯ spotify
/etc/profiles/per-user/username/bin/spotify: /nix/store/kdr1x7k36ls2j7ibmal8g9hgmgv8f0vx-curl-8.4.0/lib/libcurl-gnutls.so.4: no version information available (required by /etc/profiles/per-user/username/bin/spotify)
/nix/store/4fz9xlr1az0idh2mjnpkpwviw2algw7h-spotify-1.2.22.982.g794acc0a/share/spotify/.spotify-wrapped: /nix/store/kdr1x7k36ls2j7ibmal8g9hgmgv8f0vx-curl-8.4.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/4fz9xlr1az0idh2mjnpkpwviw2algw7h-spotify-1.2.22.982.g794acc0a/share/spotify/.spotify-wrapped)
/nix/store/4fz9xlr1az0idh2mjnpkpwviw2algw7h-spotify-1.2.22.982.g794acc0a/share/spotify/.spotify-wrapped: /nix/store/kdr1x7k36ls2j7ibmal8g9hgmgv8f0vx-curl-8.4.0/lib/libcurl-gnutls.so.4: no version information available (required by /nix/store/4fz9xlr1az0idh2mjnpkpwviw2algw7h-spotify-1.2.22.982.g794acc0a/share/spotify/.spotify-wrapped)
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
/proc/self/exe: /nix/store/kdr1x7k36ls2j7ibmal8g9hgmgv8f0vx-curl-8.4.0/lib/libcurl-gnutls.so.4: no version information available (required by /proc/self/exe)
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
```

It's only when I click the GNOME menu icon to run the client that it is broken. The contents of that file:

```
❯ cat /etc/profiles/per-user/username/share/applications/spotify.desktop
[Desktop Entry]
Type=Application
Name=Spotify
GenericName=Music Player
Icon=spotify-client
TryExec=spotify
Exec=spotify %U
Terminal=false
MimeType=x-scheme-handler/spotify;
Categories=Audio;Music;Player;AudioVideo;
StartupWMClass=spotify
```

It also works fine if I [run the desktop file directly](https://unix.stackexchange.com/a/747300/3645) using `gio launch /etc/profiles/per-user/username/share/applications/spotify.desktop` - how is that possible?

Another find: [This OpenGL workaround](https://discourse.nixos.org/t/electron-apps-cant-find-opengl/35713/14) takes care of the "Could not dlopen native EGL" errors.
