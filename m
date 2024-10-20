From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 13:48:58 +0000
Message-ID: <349975.c2424971915@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424971915
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked the udev-rules that are generated, and found this one:

```
> cat 69-bcache.rules 
# register bcache devices as they come up
# man 7 udev for syntax

SUBSYSTEM!="block", GOTO="bcache_end"
ACTION=="remove", GOTO="bcache_end"
ENV{DM_UDEV_DISABLE_OTHER_RULES_FLAG}=="1", GOTO="bcache_end"
KERNEL=="fd*|sr*", GOTO="bcache_end"

# blkid was run by the standard udev rules
# It recognised bcache (util-linux 2.24+)
ENV{ID_FS_TYPE}=="bcache", GOTO="bcache_backing_found"
# It recognised something else; bail
GOTO="bcache_backing_end"

LABEL="bcache_backing_found"
RUN{builtin}+="kmod load bcache"
RUN+="/bin/sh -c 'echo $tempnode > /sys/fs/bcache/register_quiet'"
LABEL="bcache_backing_end"

# Cached devices: symlink
DRIVER=="bcache", ENV{CACHED_UUID}=="?*", \
        SYMLINK+="bcache/by-uuid/$env{CACHED_UUID}"
DRIVER=="bcache", ENV{CACHED_LABEL}=="?*", \
        SYMLINK+="bcache/by-label/$env{CACHED_LABEL}"

LABEL="bcache_end"
```

And found this patch from nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/bcache-tools/bcache-udev-modern.patch

Every other udev rule runs `sh` from an explicit path, e.g. from `/nix/store/717iy55ncqs0wmhdkwc5fg2vci5wbmq8-bash-5.2p32/bin/sh`. But this rule uses `/bin/sh` directly, which then seems to break this build.

Ping @simonhollingshead
