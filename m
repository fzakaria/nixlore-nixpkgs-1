From: "Supergamer1337" <Supergamer1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plex-desktop: Unable to utilize hardware acceleration for decoding
Date: Sun, 09 Feb 2025 16:02:34 +0000
Message-ID: <379807.c2646373339@nixpkgs.nixlore.dev>
In-Reply-To: <379807@nixpkgs.nixlore.dev>
References: <379807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379807#issuecomment-2646373339
X-GitHub-Login: Supergamer1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, after looking in to this, this may be an issue related to libGL, as it is giving a lot of errors when starting the application in the terminal. This could potentially have to do with unstable causing a misconfiguration on my part, but I am running with the same packages as above, so it shouldn't be a problem (or the wiki does not give all the information yet, as it is unstable).

This is the current output when starting with verbose LIBGL_DEBUG:
```sh
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: using driver i915 for 11
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: using driver i915 for 11
libGL: pci id for fd 11: 8086:a7a0, driver iris
libGL: MESA-LOADER: dlopen(/nix/store/90qdz6gi9qfwz6p55imrjh69mxhnnjw5-plex-desktop-1.101.0/usr/lib/x86_64-linux-gnu/dri/iris_dri.so)
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
MESA: warning: Driver does not support the 0xa7a0 PCI ID.
libGL error: failed to create dri screen
libGL error: failed to load driver: iris
libGL: MESA-LOADER: dlopen(/nix/store/90qdz6gi9qfwz6p55imrjh69mxhnnjw5-plex-desktop-1.101.0/usr/lib/x86_64-linux-gnu/dri/swrast_dri.so)
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
libGL: Can't open configuration file /etc/drirc: No such file or directory.
libGL: Can't open configuration file /home/felbjar/.drirc: No such file or directory.
ALSA lib conf.c:4120:(snd_config_update_r) Cannot access file /usr/share/alsa/alsa.conf
qt.scenegraph.general: Using QRhi with backend OpenGL
  Graphics API debug/validation layers: 0
  QRhi profiling and debug markers: 0
  Shader/pipeline cache collection: 0
qt.scenegraph.general: Using QRhi with backend OpenGL
  Graphics API debug/validation layers: 0
  QRhi profiling and debug markers: 0
  Shader/pipeline cache collection: 0
[4908:7:0209/155322.557121:ERROR:command_buffer_proxy_impl.cc(140)] ContextResult::kTransientFailure: Failed to send GpuChannelMsg_CreateCommandBuffer.
[4814:4903:0209/155322.941846:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
[4814:4903:0209/155322.947338:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
[4814:4903:0209/155323.684069:ERROR:context_group.cc(146)] ContextResult::kFatalFailure: WebGL1 blocklisted
Dolby, Dolby Digital, Dolby Digital Plus, Dolby TrueHD and the double D symbol are trademarks of Dolby Laboratories.
ALSA lib conf.c:4120:(snd_config_update_r) Cannot access file /usr/share/alsa/alsa.conf
ALSA lib conf.c:4120:(snd_config_update_r) Cannot access file /usr/share/alsa/alsa.conf
```

There could also be more configuration missing, but since it is working for other apps (such as browsers), it might be that it is not linking correctly?
