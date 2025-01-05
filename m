From: "BSFishy" <BSFishy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix postInstall substitutions
Date: Sun, 05 Jan 2025 17:50:43 +0000
Message-ID: <371051.c2571702589@nixpkgs.nixlore.dev>
In-Reply-To: <371051@nixpkgs.nixlore.dev>
References: <371051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371051#issuecomment-2571702589
X-GitHub-Login: BSFishy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not including more details in the original description! I'm trying to fix the file paths in some of the configuration files. Grabbing LXC from unstable gives me this:

```
matt on orion in ~ took 1m8s
❯ nix-shell -p lxc

matt on orion in ~ via  impure
❯ which lxc
/nix/store/6ysbxkxc87ya1iasxjhsnyjzsnmjpxaj-lxc-6.0.3/bin/lxc

matt on orion in ~ via  impure
❯ cat /nix/store/6ysbxkxc87ya1iasxjhsnyjzsnmjpxaj-lxc-6.0.3/share/lxc/config/common.conf | rg /run/current-system/sw/share
lxc.hook.clone = /run/current-system/sw/share/lxc/hooks/clonehostname
lxc.seccomp.profile = /run/current-system/sw/share/lxc/config/common.seccomp
# Lastly, include all the configs from /run/current-system/sw/share/lxc/config/common.conf.d/
lxc.include = /run/current-system/sw/share/lxc/config/common.conf.d/
```

And even just trying to create a container fails:

```
❯ sudo $(which lxc) create -n nix-sample -t download -- -d ubuntu -r oracular -a amd64
Using image from local cache
Unpacking the rootfs

---
You just created an Ubuntu oracular amd64 (20241230_07:42) container.

To enable SSH, run: apt install openssh-server
No default root or user password are set by LXC.
lxc-create: nix-sample: ../src/lxc/parse.c: lxc_file_for_each_line_mmap: 78 No such file or directory - Failed to open file "/run/current-system/sw/share/lxc/config/common.conf"
lxc-create: nix-sample: ../src/lxc/parse.c: lxc_file_for_each_line_mmap: 129 Failed to parse config file "/var/lib/lxc/nix-sample/config" at line "lxc.include = /run/current-system/sw/share/lxc/config/common.conf"
lxc-create: nix-sample: ../src/lxc/tools/lxc_create.c: lxc_create_main: 318 Failed to create container nix-sample
```

This has been a particular issue as I've been trying to create containers and LXC starts looking for these configuration files at the wrong paths. I manually patched these for my development environment and with these changes it seems to be working fine, i.e. I'm not getting "file not found" errors anymore and I can successfully create containers.

I agree that changing fail to warn could obscure errors, but when I just reversed them initially, ran the build, got the error, and checked the files that were being substituted, the files were empty. I'm not familiar enough with Nix build to know why this might be happening, but my assumption was that these files are filled in some sort of 2-stage system where they are created and then filled later, but if these can be left as fail instead of warn, please let me know and I'll update the PR!
