From: "codebam" <codebam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Fri, 17 Jan 2025 08:33:09 +0000
Message-ID: <373891.c2597696614@nixpkgs.nixlore.dev>
In-Reply-To: <373891@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#issuecomment-2597696614
X-GitHub-Login: codebam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great here!

Edit: Never mind. I get this error when trying to update flatpaks
```
❯ flatpak update
Looking for updates…

Info: runtime org.kde.Platform branch 6.6 is end-of-life, with reason:
   We strongly recommend moving to the latest stable version of the Platform and SDK
Info: applications using this runtime:
   com.obsproject.Studio

Info: app org.ryujinx.Ryujinx branch stable is end-of-life, with reason:
   This application is no longer maintained.


        ID                                                  Branch  Op  Remote        Download
 1. [\] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
 2. [ ] org.freedesktop.Platform.GL.mesa-git                23.08   u   flathub-beta  < 144.8 MB
        ID                                                  Branch  Op  Remote        Download
 1. [\] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
 2. [ ] org.freedesktop.Platform.GL.mesa-git                23.08   u   flathub-beta  < 144.8 MB
        ID                                                  Branch  Op  Remote        Download
 1. [\] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
        ID                                                  Branch  Op  Remote        Download
 1. [✗] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
 2. [\] org.freedesktop.Platform.GL.mesa-git                23.08   u   flathub-beta      1.0 kB / 144.8 MB
        ID                                                  Branch  Op  Remote        Download
 1. [✗] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
 2. [\] org.freedesktop.Platform.GL.mesa-git                23.08   u   flathub-beta      1.0 kB / 144.8 MB
        ID                                                  Branch  Op  Remote        Download
 1. [✗] com.valvesoftware.Steam.Utility.steamtinkerlaunch   stable  u   flathub           1.0 kB / 24.2 MB
 2. [\] org.freedesktop.Platform.GL.mesa-git                23.08   u   flathub-beta      1.0 kB / 144.8 MB
 3. [ ] org.freedesktop.Platform.GL.mesa-git                24.08   u   flathub-beta  < 154.6 MB
 4. [ ] org.freedesktop.Platform.GL32.mesa-git              23.08   u   flathub-beta  < 155.1 MB
 5. [ ] org.freedesktop.Platform.GL32.mesa-git              24.08   u   flathub-beta  < 164.9 MB
 6. [ ] com.discordapp.DiscordCanary                        beta    u   flathub-beta  < 111.0 MB
 7. [ ] org.signal.Signal                                   stable  u   flathub       < 186.4 MB
 8. [ ] org.ryujinx.Ryujinx                                 stable  u   flathub        < 81.0 MB

Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-59ZK02/com.valvesoftware.Steam.Utility.steamtinkerlaunch-QPOQ02: Failed to execute child process “/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount” (No such file or directory)
Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-59ZK02/com.valvesoftware.Steam.Utility.steamtinkerlaunch-QPOQ02: Failed to execute child process “/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount” (No such file or directory)
(internal error, please report)
Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-59ZK02/org.freedesktop.Platform.GL.mesa-git-LU1P02: Failed to execute child process “/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount” (No such file or directory)
Warning: Could not unmount revokefs-fuse filesystem at /var/tmp/flatpak-cache-59ZK02/org.freedesktop.Platform.GL.mesa-git-LU1P02: Failed to execute child process “/nix/store/vsb70qwjyvj0cr55dahzdsr6xd9rnmrj-fuse-3.16.2-bin/bin/fusermount” (No such file or directory)

(flatpak update:45552): GLib-CRITICAL **: 03:46:01.099: g_propagate_error: assertion 'src != NULL' failed

(flatpak update:45552): GLib-CRITICAL **: 03:46:01.099: g_error_copy: assertion 'error != NULL' failed

(flatpak update:45552): GLib-CRITICAL **: 03:46:01.099: g_propagate_error: assertion 'src != NULL' failed
**
GLib:ERROR:../glib/gerror.c:681:g_propagate_prefixed_error: assertion failed: (*dest != NULL)
Bail out! GLib:ERROR:../glib/gerror.c:681:g_propagate_prefixed_error: assertion failed: (*dest != NULL)
Aborted (core dumped)

~ took 3s
```
I applied an override like this:
```
  nixpkgs.overlays = [
    (final: prev: {
      flatpak = inputs.flatpak-stable.legacyPackages.${pkgs.system}.flatpak;
    })
  ];
```
