From: "rustikus" <rustikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Wed, 12 Mar 2025 06:38:45 +0000
Message-ID: <389088.c2716699121@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2716699121
X-GitHub-Login: rustikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if there is something missing but I did specify these settings:

```nix
 users.users.redis = {
   isNormalUser = true;
   group = "redis";
   home = "/var/lib/redis";
   linger = true;
   createHome = true;
     subUidRanges = [
       {
         count = 65536;
         startUid = 100000;
       }
     ];
     subGidRanges = [
       {
         count = 65536;
         startGid = 100000;
       }
     ];
```

It also seems to be set correctly:

```sh
cat /etc/subuid
redis:100000:65536

cat /etc/subgid
redis:100000:65536
```

The socket also looks fine if I check as user redis

```sh
XDG_RUNTIME_DIR=/run/user/$(id -u redis)

ls -la $XDG_RUNTIME_DIR/podman/

total 0
drwxr-xr-x 2 redis redis  60 Mar 12 07:36 .
drwx------ 9 redis redis 200 Mar 12 07:36 ..
srw-rw---- 1 redis redis   0 Mar 12 07:36 podman.sock


```

But I also see this error (**Error: creating idfile: open /run/redis/ctr-id: no such file or directory**) if I start the service manually which might be related to https://github.com/flyingcircusio/nixpkgs/blob/7d443d378b07ad55686e9ba68faf16802c030025/nixos/modules/virtualisation/oci-containers.nix#L478

```sh
/nix/store/qm0mid2g4ydqysx3bh7qw2cddm60j86l-unit-script-podman-redis-start/bin/podman-redis-start

WARN[0000] The cgroupv2 manager is set to systemd but there is no systemd user session available
WARN[0000] For using systemd, you may need to log in using a user session
WARN[0000] Alternatively, you can enable lingering with: `loginctl enable-linger 995` (possibly as root)
WARN[0000] Falling back to --cgroup-manager=cgroupfs
Error: creating idfile: open /run/redis/ctr-id: no such file or directory
```

If I create /run/redis manually, the command works. But the systemd service still fails with **systemd[1]: podman-redis.service: Failed with result 'protocol'.**
