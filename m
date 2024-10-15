From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Ananicy does not work anymore on nixos-unstable
Date: Tue, 15 Oct 2024 21:53:20 +0000
Message-ID: <331320.c2415231972@nixpkgs.nixlore.dev>
In-Reply-To: <331320@nixpkgs.nixlore.dev>
References: <331320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331320#issuecomment-2415231972
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(My observations are for nixos-24.05. I have not tried other versions).

The service for ananicy-cpp does not detect that the system has cgroupsv2 (even though it does). In order to determine if cgroups2 is active, ananicy-cpp reads /etc/mtab. This file is a symbolic link to /proc/mounts.

From the perspective of my terminal shell, /proc/mounts is a symbolic link to /proc/self/mounts.

From the perspective of the ananicy-cpp systemd service, /proc/mounts does not exist (but /proc/self/mounts does). When ananicy-cpp tries to open /etc/mtab, it fails. Thus it concludes, incorrectly, that cgroupv2 options will not work.

I was able to get ananicy-cpp to work this way:

```
    services.ananicy = {
      enable = true;
      package = pkgs.ananicy-cpp.overrideAttrs (_: _: {
        postPatch = ''
          substituteInPlace src/platform/linux/cgroups.cpp \
            --replace-fail "/etc/mtab" "/proc/self/mounts"
        '';
      });
```

I don't know if this is just something that is happening on my NixOS-24.05 config, or if it is something that happens to everyone. I don't know what controls whether /proc/mounts appears. I tried turing off  various "Protect" systemd options to see if that changed the behavior, but I was not able to find an option that caused the file to appear.
