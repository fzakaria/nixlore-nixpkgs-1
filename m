From: "Supergamer1337" <Supergamer1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Sun, 09 Feb 2025 21:23:23 +0000
Message-ID: <379807.c2646607095@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2646607095
X-GitHub-Login: Supergamer1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that indeed seems to have fixed the issue, at least when running on the same generation of my config where I first discovered the issue. (I've recently updated my flake, and for some reason Plex won't open after the update. I have however not really figured out if it is a general problem with my config, and it affects other apps except Plex, or if it is isolated.)

Even though the playback is now working as expected, there are a couple of issues that I still notice with the release:

1. Plex now no longer respects my mouse cursor theme, and switches the style of it when hovering over the window (this is running on gnome, cursor set using stylix). It's not a big issue, and I'd rather have a fully functioning program than something that respects the cursor, but thought it might be good to know.

2. I still get some errors in the log from LibGL about not finding configuration files. This might just be me, as I lack knowledge of how LibGL actually works. Here's the log:
```sh
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
using driver i915 for 10
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
using driver i915 for 10
pci id for fd 10: 8086:a7a0, driver iris
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
Using DRI3 for screen 0
qt.scenegraph.general: Using QRhi with backend OpenGL
  Graphics API debug/validation layers: 0
  QRhi profiling and debug markers: 0
  Shader/pipeline cache collection: 0
qt.scenegraph.general: Using QRhi with backend OpenGL
  Graphics API debug/validation layers: 0
  QRhi profiling and debug markers: 0
  Shader/pipeline cache collection: 0
Dolby, Dolby Digital, Dolby Digital Plus, Dolby TrueHD and the double D symbol are trademarks of Dolby Laboratories.
```

However I thought I'd take a moment to thank you for taking the time to look into this! I'm always astounded by the energy you maintainers are willing to put into these things!
