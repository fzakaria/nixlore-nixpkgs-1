From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary's WebkitGTK bwrap sandboxing crashes
Date: Sat, 11 Jan 2025 17:04:35 +0000
Message-ID: <372459.c2585342830@nixpkgs.nixlore.dev>
In-Reply-To: <372459@nixpkgs.nixlore.dev>
References: <372459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372459#issuecomment-2585342830
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce with epiphany. Additionally, here's an strace of the bwrap call:
```
[pid 15441] <... clone resumed>)        = 15442
[pid 15442] close(82 <unfinished ...>
[pid 15441] openat(3, "15442/ns", O_RDONLY|O_PATH <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] read(5,  <unfinished ...>
[pid 15441] write(82, "{\n    \"child-pid\": 15442", 24 <unfinished ...>
[pid 15442] <... read resumed>"\1\0\0\0\0\0\0\0", 8) = 8
[pid 15442] close(5 <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_CHOWN <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_DAC_OVERRIDE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_DAC_READ_SEARCH <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_FOWNER <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_FSETID <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_KILL <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SETGID <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SETUID <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SETPCAP <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_LINUX_IMMUTABLE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_NET_BIND_SERVICE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_NET_BROADCAST <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_NET_ADMIN <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_NET_RAW <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_IPC_LOCK <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_IPC_OWNER <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_MODULE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_RAWIO <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_CHROOT <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_PTRACE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_PACCT <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_ADMIN <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_BOOT <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_NICE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_RESOURCE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_TIME <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYS_TTY_CONFIG <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_MKNOD <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_LEASE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_AUDIT_WRITE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_AUDIT_CONTROL <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SETFCAP <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_MAC_OVERRIDE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_MAC_ADMIN <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_SYSLOG <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_WAKE_ALARM <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_BLOCK_SUSPEND <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_AUDIT_READ <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_PERFMON <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_BPF <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] prctl(PR_CAPBSET_DROP, CAP_CHECKPOINT_RESTORE <unfinished ...>
[pid 15442] <... prctl resumed>)        = 0
[pid 15442] openat(3, "self", O_RDONLY|O_PATH <unfinished ...>
[pid 15442] <... openat resumed>)       = 5
[pid 15442] openat(5, "uid_map", O_RDWR|O_CLOEXEC <unfinished ...>
[pid 15442] <... openat resumed>)       = 6
[pid 15442] write(6, "0 1000 1\n", 9 <unfinished ...>
[pid 15442] <... write resumed>)        = 9
[pid 15442] close(6 <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] openat(5, "setgroups", O_RDWR|O_CLOEXEC <unfinished ...>
[pid 15442] <... openat resumed>)       = 6
[pid 15442] write(6, "deny\n", 5 <unfinished ...>
[pid 15442] <... write resumed>)        = 5
[pid 15442] close(6 <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] openat(5, "gid_map", O_RDWR|O_CLOEXEC <unfinished ...>
[pid 15442] <... openat resumed>)       = 6
[pid 15442] write(6, "0 100 1\n", 8 <unfinished ...>
[pid 15442] <... write resumed>)        = 8
[pid 15442] close(6 <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] close(5 <unfinished ...>
[pid 15442] <... close resumed>)        = 0
[pid 15442] umask(000 <unfinished ...>
[pid 15442] <... umask resumed>)        = 022
[pid 15442] readlink("/etc",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys/block",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys/bus",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys/class",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys/dev",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/sys/devices",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/usr",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/usr/share",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 ENOENT (No such file or directory)
[pid 15442] readlink("/usr",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/usr/local",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EINVAL (Invalid argument)
[pid 15442] readlink("/usr/local/share",  <unfinished ...>
[pid 15442] <... readlink resumed>0x7ffc80478780, 1023) = -1 EACCES (Permission denied)
[pid 15442] write(2, "bwrap: ", 7bwrap:  <unfinished ...>
[pid 15442] <... write resumed>)        = 7
[pid 15442] write(2, "Can't find source path /usr/local/share", 39Can't find source path /usr/local/share <unfinished ...>
[pid 15442] <... write resumed>)        = 39
[pid 15442] write(2, ": Permission denied", 19: Permission denied <unfinished ...>
[pid 15442] <... write resumed>)        = 19
[pid 15442] write(2, "\n", 1
[pid 15442] <... write resumed>)        = 1
[pid 15442] exit_group(1 <unfinished ...>
[pid 15442] <... exit_group resumed>)   = ?
[pid 15442] +++ exited with 1 +++
```
It does seem to exit right after the permission denied on /usr/local/share.
The bwrap call is `/nix/store/bxcj327vrz40n9p61xrrwyp8nr5s5b7a-bubblewrap-0.11.0/bin/bwrap --args 40 -- /nix/store/8rjwwr7a9m107ay1vdka0wz18y2d5kr0-xdg-dbus-proxy-0.1.6/bin/xdg-dbus-proxy --args=80`

I updated to latest nixos-unstable, and the bug is still there.
