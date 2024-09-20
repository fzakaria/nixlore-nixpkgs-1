From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris fails to start Steam
Date: Fri, 20 Sep 2024 19:20:05 +0000
Message-ID: <342090.c2364417183@nixpkgs.nixlore.dev>
In-Reply-To: <342090@nixpkgs.nixlore.dev>
References: <342090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342090#issuecomment-2364417183
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem here, used to work, since a few days/1-2 weeks(?) not anymore
also on unstable 24.11
```
$ lutris 
2024-09-20 21:14:49,051: Starting Lutris 0.5.17
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/./vulkaninfo.h:456:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
2024-09-20 21:14:49,218: ['vulkaninfo', '--summary'] command failed: Command '['vulkaninfo', '--summary']' returned non-zero exit status 1.
2024-09-20 21:14:49,218:  (8086:9a49 1028:0a38 i915) Driver 24.2.2
2024-09-20 21:15:02,558: Runtime disabled by system configuration
2024-09-20 21:15:02,558: Accessing game config while runner wasn't given one.
2024-09-20 21:15:02,558: Accessing game config while runner wasn't given one.
lutris-wrapper: /usr/bin/steam
Started initial process 47939 from /usr/bin/steam
Start monitoring process.
bwrap: Can't find source path /etc/NIXOS: No such file or directory
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
^C

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.11 (Vicuna), 24.11pre683289.c04d5652cfa9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(xyz00777): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
