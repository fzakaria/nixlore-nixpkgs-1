From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Various ALSA configuration files are baked into packages, making them hard to extend
Date: Thu, 03 Apr 2025 04:41:20 +0000
Message-ID: <395660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395660
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## The problem

Various ALSA subsystems exclusively look for configuration files in the "share" package directory, and not in a user-modifiable location such as `/etc`. On regular distros, this isn't usually an issue, because custom files can be placed in the common `/usr/share` directory. On NixOS, this is a problem, because each package has its own read-only equivalent of `/usr/share` to store resources.

Adding additional configuration files for said subsystems is a common task when configuring audio hardware, especially for embedded systems. Even if a sound daemon like PulseAudio or PipeWire is in use, they themselves still use these underlying systems, so configuration is still required.

The subsystems in question are as follows:

- [General ALSA configuration](https://github.com/alsa-project/alsa-lib/tree/master/src/conf)
- [ALSA Use Case Configuration (UCM)](https://www.alsa-project.org/alsa-doc/alsa-lib/group__ucm__conf.html)
  - Uses a subdirectory in the general configuration directory by default
- [`alsactl init`](https://github.com/alsa-project/alsa-utils/tree/master/alsactl/init) (and other subcommands that invoke it first)

## Solutions

The problematic logic is implemented in libraries, not a daemon, so the only way to use additional configuration files on a system-wide basis is to find every application that uses `alsa-lib` or `alsactl`, and patch/launch it in a way that reads files in a system wide location. This is impractical.

The first two systems are able to look in another location with an environment variable, so NixOS could potentially set `environment.variables` and `systemd.globalVariables` - but this would rebuild every single service unit whenever the ALSA configuration changes, which isn't great.

The best solution in my mind would be to add patches to these ALSA tools and libraries to allow them to look in a user-writable configuration directory that suits NixOS (i.e. `/etc`).

A problem with the latter solution is that it will prevent these subsystems from finding their own configuration files on non-NixOS systems. I'm not sure how much of an issue this is, as these relate to hardware/system configuration and would generally be under the control of the non-NixOS distro anyway. Also, in the current state, the default configurations are in use, rather than the distro's - which is also incorrect behaviour.

CC ALSA package maintainers: @L-as

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395660
